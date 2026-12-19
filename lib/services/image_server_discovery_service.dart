import '../utils/lan_port_sweep.dart';
import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

import 'lm_studio_discovery_service.dart';

/// An image server found on this machine or the local network.
class DiscoveredImageServer {
  final String host;
  final int port;

  /// `'comfyui'` or `'a1111'`, the values of `AppSettings.imageGenProvider`.
  final String provider;
  final bool thisMachine;

  /// The server answered but wants a login.
  final bool needsLogin;

  const DiscoveredImageServer({
    required this.host,
    required this.port,
    required this.provider,
    this.thisMachine = false,
    this.needsLogin = false,
  });

  String get url => 'http://$host:$port';

  String get providerLabel =>
      provider == 'comfyui' ? 'ComfyUI' : 'AUTOMATIC1111';
}

/// What a server is, from its answers to the two probe requests. Null when
/// it is neither ComfyUI nor an AUTOMATIC1111-style server (Forge, SD.Next
/// and reForge answer the same API).
@visibleForTesting
({String provider, bool needsLogin})? classifyImageServer({
  required int? systemStatsStatus,
  required String? systemStatsBody,
  required int? optionsStatus,
  required String? optionsBody,
}) {
  Object? json(String? body) {
    if (body == null || body.isEmpty) return null;
    try {
      return jsonDecode(body);
    } catch (_) {
      return null;
    }
  }

  // ComfyUI: /system_stats is a map with "system" and "devices".
  final stats = json(systemStatsBody);
  if (systemStatsStatus == 200 &&
      stats is Map &&
      (stats.containsKey('system') || stats.containsKey('devices'))) {
    return (provider: 'comfyui', needsLogin: false);
  }
  // A1111: /sdapi/v1/options is a map of settings.
  final options = json(optionsBody);
  if (optionsStatus == 200 &&
      options is Map &&
      (options.containsKey('sd_model_checkpoint') ||
          options.containsKey('samples_format') ||
          options.containsKey('CLIP_stop_at_last_layers'))) {
    return (provider: 'a1111', needsLogin: false);
  }
  // A1111 started with --api-auth answers 401 on its API paths.
  if (optionsStatus == 401) return (provider: 'a1111', needsLogin: true);
  return null;
}

/// Finds ComfyUI and AUTOMATIC1111 servers: this machine first (desktop and
/// simulators), then every address on the local /24 network.
///
/// A server only shows up from another device when it listens on the
/// network (`--listen`); by default both listen on localhost only.
class ImageServerDiscoveryService {
  ImageServerDiscoveryService._();
  static final ImageServerDiscoveryService instance =
      ImageServerDiscoveryService._();

  /// ComfyUI (8188, and 8000 for the desktop app), AUTOMATIC1111 and Forge
  /// (7860, and 7861 when 7860 was taken).
  static const List<int> ports = [8188, 8000, 7860, 7861];

  Future<List<DiscoveredImageServer>> scan({
    Duration socketTimeout = const Duration(milliseconds: 220),
    int concurrency = 48,
    void Function(List<DiscoveredImageServer> soFar)? onFound,
  }) async {
    final hits = <String, DiscoveredImageServer>{};
    List<DiscoveredImageServer> snapshot() => hits.values.toList()
      ..sort((a, b) {
        if (a.thisMachine != b.thisMachine) return a.thisMachine ? -1 : 1;
        final host = a.host.compareTo(b.host);
        return host != 0 ? host : a.port.compareTo(b.port);
      });

    Future<void> probeHost(
      String host, {
      required bool thisMachine,
      Duration? timeout,
    }) async {
      for (final port in ports) {
        final found = await _probe(
          host,
          port,
          socketTimeout: timeout ?? socketTimeout,
          thisMachine: thisMachine,
        );
        if (found != null) {
          hits[found.url] = found;
          onFound?.call(snapshot());
        }
      }
    }

    final lan = LmStudioDiscoveryService.instance;
    final local = await lan.localPrivateIpv4();
    final onPhone = Platform.isIOS || Platform.isAndroid;
    // A phone's own loopback is the phone; a simulator shares the Mac's.
    if (!onPhone || await lan.shouldProbeLoopback()) {
      await probeHost(
        '127.0.0.1',
        thisMachine: true,
        timeout: const Duration(milliseconds: 700),
      );
    }
    if (local != null) {
      final octets = local.split('.');
      if (octets.length == 4) {
        final prefix = '${octets[0]}.${octets[1]}.${octets[2]}';
        // The sweep of the whole network runs off the UI thread; only the
        // few addresses that answer are looked at here.
        final probes = <Future<void>>[];
        final gate = ProbeGate();
        await for (final open in sweepOpenPorts(
          prefix: prefix,
          ports: ports,
          // This machine was covered through loopback on desktop.
          skipHost: onPhone ? null : local,
          timeout: socketTimeout,
          concurrency: concurrency,
        )) {
          // See [ProbeGate]: a network that accepts every connection.
          if (gate.isFull) break;
          probes.add(gate.run(() async {
            final found = await _probe(
              open.host,
              open.port,
              socketTimeout: const Duration(milliseconds: 700),
              thisMachine: false,
            );
            if (found != null) {
              hits[found.url] = found;
              onFound?.call(snapshot());
            }
          }));
        }
        await Future.wait(probes);
      }
    }
    return snapshot();
  }

  Future<DiscoveredImageServer?> _probe(
    String host,
    int port, {
    required Duration socketTimeout,
    required bool thisMachine,
  }) async {
    try {
      final socket = await Socket.connect(host, port, timeout: socketTimeout);
      socket.destroy();
    } catch (_) {
      return null;
    }
    final timeout =
        thisMachine ? const Duration(seconds: 4) : const Duration(seconds: 2);
    Future<http.Response?> get(String path) async {
      try {
        return await http
            .get(Uri.parse('http://$host:$port$path'))
            .timeout(timeout);
      } catch (_) {
        return null;
      }
    }

    final stats = await get('/system_stats');
    // Only ask the second question when the first didn't settle it.
    final isComfy = classifyImageServer(
          systemStatsStatus: stats?.statusCode,
          systemStatsBody: stats?.body,
          optionsStatus: null,
          optionsBody: null,
        ) !=
        null;
    final options = isComfy ? null : await get('/sdapi/v1/options');
    final kind = classifyImageServer(
      systemStatsStatus: stats?.statusCode,
      systemStatsBody: stats?.body,
      optionsStatus: options?.statusCode,
      optionsBody: options?.body,
    );
    if (kind == null) return null;
    return DiscoveredImageServer(
      host: host,
      port: port,
      provider: kind.provider,
      thisMachine: thisMachine,
      needsLogin: kind.needsLogin,
    );
  }
}
