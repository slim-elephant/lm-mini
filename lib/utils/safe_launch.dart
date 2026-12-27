import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart' as ul;

export 'package:url_launcher/url_launcher.dart' show LaunchMode;

/// Opens [uri] and never throws.
///
/// `launchUrl` throws a PlatformException ("Error while launching …") when
/// the in-app browser cannot be shown, for example on iOS while a sheet is
/// on screen. A link the user tapped then did nothing and an error report
/// was filed. Here a failed in-app open is tried once more in the system
/// browser, and any other failure is `false`.
Future<bool> safeLaunchUrl(
  Uri uri, {
  ul.LaunchMode mode = ul.LaunchMode.platformDefault,
  @visibleForTesting Future<bool> Function(Uri, ul.LaunchMode)? launcher,
}) async {
  final open = launcher ?? (u, m) => ul.launchUrl(u, mode: m);
  try {
    if (await open(uri, mode)) return true;
  } catch (e) {
    debugPrint('safeLaunchUrl: $mode failed for ${uri.host}: $e');
  }
  if (mode == ul.LaunchMode.externalApplication) return false;
  try {
    return await open(uri, ul.LaunchMode.externalApplication);
  } catch (e) {
    debugPrint('safeLaunchUrl: external open failed for ${uri.host}: $e');
    return false;
  }
}
