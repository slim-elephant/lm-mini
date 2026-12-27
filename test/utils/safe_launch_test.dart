import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/safe_launch.dart';

/// Tickets: "PlatformException(Error, Error while launching https://…)".
void main() {
  final uri = Uri.parse('https://searx.space/');

  test('a failed in-app open is tried again in the system browser', () async {
    final modes = <LaunchMode>[];
    final ok = await safeLaunchUrl(uri, launcher: (u, m) async {
      modes.add(m);
      if (m == LaunchMode.platformDefault) {
        throw PlatformException(code: 'Error', message: 'Error while launching');
      }
      return true;
    });
    expect(ok, isTrue);
    expect(modes, [LaunchMode.platformDefault, LaunchMode.externalApplication]);
  });

  test('never throws when nothing can open the link', () async {
    final ok = await safeLaunchUrl(uri,
        launcher: (u, m) async => throw PlatformException(code: 'Error'));
    expect(ok, isFalse);
  });

  test('an external open is not repeated', () async {
    var calls = 0;
    final ok = await safeLaunchUrl(uri, mode: LaunchMode.externalApplication,
        launcher: (u, m) async {
      calls++;
      return false;
    });
    expect(ok, isFalse);
    expect(calls, 1);
  });
}
