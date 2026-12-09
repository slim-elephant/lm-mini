/// Cleans up an image server address as typed: repairs a mangled scheme
/// (`http//host`, `http:/host`, `http:host`), adds `http://` when there is
/// none, and drops trailing slashes (proxies reject `//` in paths).
/// Returns an empty string for blank input.
String normalizeImageServerUrl(String raw) {
  var url = raw.trim();
  if (url.isEmpty) return '';
  // Spaces creep in from autocorrect and pasted text.
  url = url.replaceAll(RegExp(r'\s+'), '');
  final scheme = RegExp(r'^(https?)[:;]*/*', caseSensitive: false)
      .firstMatch(url);
  // "http" must be followed by ":" or "/" to be a scheme and not the start
  // of a host name such as "httpbox.local".
  if (scheme != null &&
      scheme.end > scheme.group(1)!.length &&
      scheme.end < url.length) {
    url = '${scheme.group(1)!.toLowerCase()}://${url.substring(scheme.end)}';
  } else if (!url.contains('://')) {
    url = 'http://$url';
  }
  while (url.endsWith('/')) {
    url = url.substring(0, url.length - 1);
  }
  return url;
}

/// Whether [url] (already normalized) names a server: an http(s) address
/// with a host.
bool isValidImageServerUrl(String url) {
  final uri = Uri.tryParse(url);
  return uri != null &&
      (uri.scheme == 'http' || uri.scheme == 'https') &&
      uri.host.isNotEmpty;
}

/// Why a connection test failed, as far as the error text tells.
enum ImageServerProblem {
  /// The address itself is wrong; nothing was contacted.
  invalidAddress,

  /// Nothing answered at the address.
  unreachable,

  /// Something answered, but not the way an image server does.
  other,
}

ImageServerProblem classifyImageServerError(String error) {
  final e = error.toLowerCase();
  if (e.contains('no host specified') ||
      e.contains('invalid argument') ||
      e.contains('formatexception') ||
      e.contains('invalid port') ||
      e.contains('scheme')) {
    return ImageServerProblem.invalidAddress;
  }
  if (e.contains('socketexception') ||
      e.contains('connection refused') ||
      e.contains('connection failed') ||
      e.contains('timed out') ||
      e.contains('timeoutexception') ||
      e.contains('failed host lookup') ||
      e.contains('network is unreachable') ||
      e.contains('no route to host') ||
      e.contains('connection closed') ||
      e.contains('connection reset')) {
    return ImageServerProblem.unreachable;
  }
  return ImageServerProblem.other;
}

