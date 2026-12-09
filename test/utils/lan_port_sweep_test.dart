import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/lan_port_sweep.dart';

void main() {
  test('finds the address that has the port open, and ends', () async {
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(server.close);
    server.listen((socket) => socket.destroy());

    final found = await sweepOpenPorts(
      prefix: '127.0.0',
      ports: [server.port],
      timeout: const Duration(milliseconds: 150),
    ).toList().timeout(const Duration(seconds: 30));

    expect(found, contains((host: '127.0.0.1', port: server.port)));
  });

  test('the address to skip is not tried', () async {
    final server = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
    addTearDown(server.close);
    server.listen((socket) => socket.destroy());

    final found = await sweepOpenPorts(
      prefix: '127.0.0',
      ports: [server.port],
      skipHost: '127.0.0.1',
      timeout: const Duration(milliseconds: 150),
    ).toList().timeout(const Duration(seconds: 30));

    expect(found.where((o) => o.host == '127.0.0.1'), isEmpty);
  });

  test('a network with nothing on it gives an empty result', () async {
    // TEST-NET-1: reserved, never routed.
    final found = await sweepOpenPorts(
      prefix: '192.0.2',
      ports: [9],
      timeout: const Duration(milliseconds: 40),
    ).toList().timeout(const Duration(seconds: 30));
    expect(found, isEmpty);
  });
}
