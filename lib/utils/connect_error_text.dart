/// Plain words for a failed attempt to reach a server the user typed in.
///
/// The connect sheets used to show the raw exception ("ClientException with
/// SocketException: Connection refused (OS Error: …)"), which reads like a
/// broken app. A Google Play reviewer who pressed Connect with no LM Studio
/// running saw exactly that and rejected the release as unresponsive.
library;

/// Why [typed] cannot be used as a server address, or null when it can.
/// [typed] is what the user entered, before any scheme is added.
String? serverAddressProblem(String typed) {
  var host = typed.trim();
  if (host.isEmpty) return 'Enter the address of your computer.';
  if (host.contains(RegExp(r'\s'))) {
    return 'An address has no spaces. Example: 192.168.1.20';
  }
  host = host.replaceFirst(RegExp(r'^[a-zA-Z][a-zA-Z0-9+\-.]*://'), '');
  host = host.split('/').first;
  if (host.isEmpty) return 'Enter the address of your computer.';
  // Four numbers with dots: all of them must be there and in range.
  final bare = host.replaceFirst(RegExp(r':\d*$'), '');
  if (RegExp(r'^[\d.]+$').hasMatch(bare)) {
    final parts = bare.split('.');
    final complete = parts.length == 4 &&
        parts.every((p) {
          final n = int.tryParse(p);
          return p.isNotEmpty && n != null && n >= 0 && n <= 255;
        });
    if (!complete) {
      return 'That address is not complete. It has four numbers, '
          'for example 192.168.1.20';
    }
  }
  return null;
}

/// Why [typed] cannot be used as a port, or null when it can (empty is fine).
String? serverPortProblem(String typed) {
  final t = typed.trim();
  if (t.isEmpty) return null;
  final n = int.tryParse(t);
  if (n == null || n < 1 || n > 65535) {
    return 'The port is a number from 1 to 65535.';
  }
  return null;
}

/// What to tell the user when connecting to [app] (for example "LM Studio")
/// failed with [error] (an exception or its text). [onPhone] adds the hints
/// that only make sense when the server is on another machine.
String connectFailureText(
  Object? error, {
  required String app,
  required bool onPhone,
}) {
  final raw = (error ?? '').toString();
  final s = raw.toLowerCase();
  final loopback = s.contains('localhost') || s.contains('127.0.0.1');

  if (s.contains('formatexception') ||
      s.contains('invalid argument') ||
      s.contains('no host specified') ||
      s.contains('invalid port')) {
    return 'That doesn\'t look like an address. Example: 192.168.1.20';
  }
  if (onPhone && loopback) {
    return '"localhost" is this phone, not your computer. Enter the '
        'computer\'s address on your Wi‑Fi (for example 192.168.1.20). '
        '$app shows it where you start its server.';
  }
  if (s.contains('refused') || s.contains('errno = 111') ||
      s.contains('errno = 61')) {
    return 'Nothing answered at that address. Open $app on your computer, '
        'start its server, and try again.';
  }
  if (s.contains('failed host lookup') ||
      s.contains('nodename nor servname') ||
      s.contains('no address associated')) {
    return 'That address could not be found. Check it for typos.';
  }
  if (s.contains('handshake') ||
      s.contains('wrong version number') ||
      s.contains('certificate')) {
    return 'The server did not accept a secure connection. Try the address '
        'with http:// instead of https://.';
  }
  if (s.contains('timed out') ||
      s.contains('timeout') ||
      s.contains('unreachable') ||
      s.contains('no route') ||
      s.contains('host is down') ||
      s.contains('socketexception') ||
      s.contains('connection closed') ||
      s.contains('connection reset')) {
    return onPhone
        ? 'Couldn\'t reach that address. Check it, make sure $app\'s server '
            'is running, and that this phone is on the same Wi‑Fi as the '
            'computer.'
        : 'Couldn\'t reach that address. Check it and make sure $app\'s '
            'server is running.';
  }
  final status = RegExp(r'status (\d{3})').firstMatch(s)?.group(1);
  if (status != null) {
    return 'Something answered at that address, but not $app '
        '(it replied $status). Check the address and port.';
  }
  return 'Couldn\'t connect. Check the address and that $app\'s server is '
      'running.';
}
