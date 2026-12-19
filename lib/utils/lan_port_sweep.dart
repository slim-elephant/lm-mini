/// Finds which addresses of a home network have a port open, without
/// doing the work on the UI thread.
library;

import 'dart:async';
import 'dart:io';
import 'dart:isolate';

/// An address and port that accepted a connection.
typedef OpenPort = ({String host, int port});

/// Tries every address `prefix.1` to `prefix.254` on each of [ports] and
/// yields the ones that accept a connection, as they are found.
///
/// The sweep runs in its own isolate. It is well over a thousand connection
/// attempts; on Android each one asks the system's network service for
/// leave before it starts, on the calling thread. Done on the UI thread,
/// that is what froze the first screen while the network was searched
/// (Play reported "Input dispatching timed out" inside a socket connect).
///
/// [skipHost] is left out (this device). The stream ends when every
/// address has been tried, or early if the isolate cannot start; it never
/// throws.
Stream<OpenPort> sweepOpenPorts({
  required String prefix,
  required List<int> ports,
  String? skipHost,
  Duration timeout = const Duration(milliseconds: 220),
  int concurrency = 48,
}) {
  final controller = StreamController<OpenPort>();
  final receive = ReceivePort();
  Isolate? isolate;
  var finished = false;

  void finish() {
    if (finished) return;
    finished = true;
    receive.close();
    isolate?.kill(priority: Isolate.immediate);
    if (!controller.isClosed) controller.close();
  }

  receive.listen((message) {
    if (message is List && message.length == 2) {
      if (!controller.isClosed) {
        controller.add((host: message[0] as String, port: message[1] as int));
      }
    } else {
      // "done", an error report, or the isolate's exit.
      finish();
    }
  });
  controller.onCancel = finish;

  Isolate.spawn(
    _sweep,
    _SweepJob(
      reply: receive.sendPort,
      prefix: prefix,
      ports: ports,
      skipHost: skipHost,
      timeoutMs: timeout.inMilliseconds,
      concurrency: concurrency.clamp(1, 128),
    ),
    onError: receive.sendPort,
    onExit: receive.sendPort,
    debugName: 'lan sweep',
  ).then((spawned) {
    isolate = spawned;
    if (finished) spawned.kill(priority: Isolate.immediate);
  }).catchError((Object _) {
    finish();
  });

  return controller.stream;
}

class _SweepJob {
  final SendPort reply;
  final String prefix;
  final List<int> ports;
  final String? skipHost;
  final int timeoutMs;
  final int concurrency;

  const _SweepJob({
    required this.reply,
    required this.prefix,
    required this.ports,
    required this.skipHost,
    required this.timeoutMs,
    required this.concurrency,
  });
}

Future<void> _sweep(_SweepJob job) async {
  final timeout = Duration(milliseconds: job.timeoutMs);
  var next = 1;

  Future<void> worker() async {
    while (true) {
      final current = next++;
      if (current > 254) return;
      final host = '${job.prefix}.$current';
      if (host == job.skipHost) continue;
      for (final port in job.ports) {
        try {
          final socket = await Socket.connect(host, port, timeout: timeout);
          socket.destroy();
          job.reply.send([host, port]);
        } catch (_) {
          // Closed, filtered or nobody there.
        }
      }
    }
  }

  await Future.wait(List.generate(job.concurrency, (_) => worker()));
  job.reply.send('done');
}

/// Lets at most [limit] look-ups run at once, and at most [maxTotal] in all.
///
/// The addresses the sweep reports are looked at again from the UI isolate
/// (an HTTP request or several each). A normal home network has a handful.
/// A network that accepts every connection (a captive portal, a filtering
/// proxy, some test labs) reports over a thousand, and starting all of them
/// at once from the UI thread froze the screen the same way the sweep once
/// did. Past [maxTotal] the rest are dropped: such a network has no real
/// server to find.
class ProbeGate {
  ProbeGate({this.limit = 6, this.maxTotal = 48});

  final int limit;
  final int maxTotal;

  int _running = 0;
  int _accepted = 0;
  final _waiting = <Completer<void>>[];

  /// True once [maxTotal] look-ups were taken; later ones are skipped.
  bool get isFull => _accepted >= maxTotal;

  /// Runs [work] when a slot is free. Returns at once, doing nothing, when
  /// the gate is full. Never throws.
  Future<void> run(Future<void> Function() work) async {
    if (isFull) return;
    _accepted++;
    if (_running >= limit) {
      final turn = Completer<void>();
      _waiting.add(turn);
      await turn.future;
    }
    _running++;
    try {
      await work();
    } catch (_) {
      // A failed look-up is simply not a server.
    } finally {
      _running--;
      if (_waiting.isNotEmpty) _waiting.removeAt(0).complete();
    }
  }
}
