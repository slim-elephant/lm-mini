import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/connect_error_text.dart';
import 'package:lm_mini/utils/lan_port_sweep.dart';
import 'package:lm_mini/utils/server_url.dart';

void main() {
  group('serverAddressProblem', () {
    test('accepts what people type', () {
      for (final ok in [
        '192.168.1.20',
        'http://192.168.1.20',
        '192.168.1.20:1234',
        'my-mac.local',
        'https://example.com/v1',
        ' 10.0.0.5 ',
      ]) {
        expect(serverAddressProblem(ok), isNull, reason: ok);
      }
    });

    test('rejects empty, spaced and unfinished addresses', () {
      expect(serverAddressProblem(''), isNotNull);
      expect(serverAddressProblem('http://'), isNotNull);
      expect(serverAddressProblem('192.168 1.20'), contains('no spaces'));
      // The prefilled start of an address, sent as it is.
      expect(serverAddressProblem('http://192.168.1.'), contains('four'));
      expect(serverAddressProblem('192.168.1'), contains('four'));
      expect(serverAddressProblem('192.168.1.999'), contains('four'));
    });
  });

  test('serverPortProblem', () {
    expect(serverPortProblem(''), isNull);
    expect(serverPortProblem('1234'), isNull);
    expect(serverPortProblem('0'), isNotNull);
    expect(serverPortProblem('70000'), isNotNull);
    expect(serverPortProblem('12a'), isNotNull);
  });

  group('connectFailureText', () {
    String say(String raw, {bool onPhone = true}) =>
        connectFailureText(raw, app: 'LM Studio', onPhone: onPhone);

    test('never shows the raw exception', () {
      const raws = [
        'Connection failed: ClientException with SocketException: Connection '
            'refused (OS Error: Connection refused, errno = 111), address = '
            '192.168.1.9, port = 59294, uri=http://192.168.1.9:1234/api/v1/models',
        'Connection failed: FormatException: Scheme not starting with '
            'alphabetic character (at character 1)',
        'Connection timed out. Make sure LM Studio server is running.',
        'SocketException: Failed host lookup: \'nope.local\'',
        'HandshakeException: Handshake error in client (WRONG_VERSION_NUMBER)',
        'Server returned status 404',
        'something nobody expected',
        '',
      ];
      for (final raw in raws) {
        final text = say(raw);
        expect(text, isNot(contains('Exception')), reason: raw);
        expect(text, isNot(contains('errno')), reason: raw);
        expect(text, isNot(contains('uri=')), reason: raw);
        expect(text.trim(), isNotEmpty);
      }
    });

    test('says what to do for each cause', () {
      expect(say('Connection refused, errno = 111 http://192.168.1.9:1234'),
          contains('start its server'));
      expect(say('TimeoutException after 0:00:05'), contains('same Wi‑Fi'));
      expect(say('TimeoutException', onPhone: false),
          isNot(contains('Wi‑Fi')));
      expect(say('Failed host lookup'), contains('typos'));
      expect(say('FormatException: bad'), contains('192.168.1.20'));
      expect(say('Server returned status 404'), contains('404'));
    });

    test('localhost on a phone is explained, not reported as refused', () {
      final text = say('Connection refused, errno = 111, address = localhost '
          'http://localhost:1234');
      expect(text, contains('this phone'));
      // On a computer localhost is right, so it is the usual advice.
      expect(
        say('Connection refused http://localhost:1234', onPhone: false),
        contains('start its server'),
      );
    });
  });

  test('an address typed without http:// becomes a usable URL', () {
    // What the first-run sheet builds from "192.168.1.20" + port 1234. It
    // was sent as it is and failed with "Scheme not starting with
    // alphabetic character".
    final url = normalizeLmStudioBaseUrl('192.168.1.20:1234');
    expect(url, 'http://192.168.1.20:1234');
    expect(Uri.parse('$url/api/v1/models').host, '192.168.1.20');
    expect(normalizeLmStudioBaseUrl('http://192.168.1.20:1234/v1'),
        'http://192.168.1.20:1234');
  });

  group('ProbeGate', () {
    test('never runs more than its limit at once', () async {
      final gate = ProbeGate(limit: 3, maxTotal: 100);
      var running = 0;
      var peak = 0;
      var done = 0;
      await Future.wait(List.generate(40, (_) {
        return gate.run(() async {
          running++;
          if (running > peak) peak = running;
          await Future<void>.delayed(const Duration(milliseconds: 2));
          running--;
          done++;
        });
      }));
      expect(peak, 3);
      expect(done, 40);
    });

    test('drops everything past maxTotal', () async {
      // A network where all 1,524 address and port pairs answer.
      final gate = ProbeGate(limit: 6, maxTotal: 48);
      var started = 0;
      await Future.wait(List.generate(1524, (_) {
        return gate.run(() async {
          started++;
          await Future<void>.delayed(Duration.zero);
        });
      }));
      expect(started, 48);
      expect(gate.isFull, isTrue);
    });

    test('a failing look-up frees its slot', () async {
      final gate = ProbeGate(limit: 1, maxTotal: 10);
      var ran = 0;
      await gate.run(() async => throw StateError('boom'));
      await gate.run(() async => ran++).timeout(const Duration(seconds: 1));
      expect(ran, 1);
    });
  });
}
