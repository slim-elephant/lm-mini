/// Task mode's browser: a real web page the model can open, read, click,
/// fill in and scroll. The page lives in a floating window the user can
/// watch (see `AgentBrowserWindow`), so they see what the task is doing.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'agent_browser_script.dart';

const String kAgentBrowserOpenTool = 'browser_open';
const String kAgentBrowserClickTool = 'browser_click';
const String kAgentBrowserTypeTool = 'browser_type';
const String kAgentBrowserScrollTool = 'browser_scroll';

bool isAgentBrowserTool(String toolName) =>
    toolName == kAgentBrowserOpenTool ||
    toolName == kAgentBrowserClickTool ||
    toolName == kAgentBrowserTypeTool ||
    toolName == kAgentBrowserScrollTool;

/// Added to the task instructions when the browser is offered.
const String kAgentBrowserInstruction = '''
Browser: $kAgentBrowserOpenTool loads a web page and returns its text. Parts of the page you can use are marked [n]: click one with $kAgentBrowserClickTool, fill one in with $kAgentBrowserTypeTool, and see more of a long page with $kAgentBrowserScrollTool. After every action you get the page as it is now, with new numbers. When you know the address of a site's search results, open it directly instead of filling in its form. If a page asks to sign in or shows a robot check, use another site or tell the user.''';

List<Map<String, dynamic>> agentBrowserToolDefinitions() => [
      {
        'type': 'function',
        'function': {
          'name': kAgentBrowserOpenTool,
          'description':
              'Open a web page in the browser and read it. Give a full '
                  'address (https://…), or plain words to search the web for.',
          'parameters': {
            'type': 'object',
            'properties': {
              'url': {
                'type': 'string',
                'description': 'Web address, or words to search for',
              },
            },
            'required': ['url'],
            'additionalProperties': false,
          },
          'strict': true,
        },
      },
      {
        'type': 'function',
        'function': {
          'name': kAgentBrowserClickTool,
          'description':
              'Click a link, button or option on the open page. Use the '
                  'number shown in [n] for it.',
          'parameters': {
            'type': 'object',
            'properties': {
              'id': {
                'type': 'integer',
                'description': 'The number in [n] of what to click',
              },
            },
            'required': ['id'],
            'additionalProperties': false,
          },
          'strict': true,
        },
      },
      {
        'type': 'function',
        'function': {
          'name': kAgentBrowserTypeTool,
          'description':
              'Type into a text field on the open page, or pick an option '
                  'of a drop-down. Set submit to true to press Enter after.',
          'parameters': {
            'type': 'object',
            'properties': {
              'id': {
                'type': 'integer',
                'description': 'The number in [n] of the field',
              },
              'text': {'type': 'string', 'description': 'What to type'},
              'submit': {
                'type': 'boolean',
                'description': 'Press Enter after typing',
              },
            },
            'required': ['id', 'text', 'submit'],
            'additionalProperties': false,
          },
          'strict': true,
        },
      },
      {
        'type': 'function',
        'function': {
          'name': kAgentBrowserScrollTool,
          'description': 'Scroll the open page to read more of it.',
          'parameters': {
            'type': 'object',
            'properties': {
              'direction': {
                'type': 'string',
                'enum': ['down', 'up', 'top', 'bottom'],
              },
            },
            'required': ['direction'],
            'additionalProperties': false,
          },
          'strict': true,
        },
      },
    ];

// ── What the browser may open ───────────────────────────────────────────────

/// True for hosts on the user's own machine or network. A page could tell
/// the model to open the router or another device at home and send what it
/// reads elsewhere, so the task's browser stays on the public web.
bool agentBrowserBlocksHost(String host) {
  var h = host.toLowerCase().trim();
  if (h.startsWith('[') && h.endsWith(']')) h = h.substring(1, h.length - 1);
  if (h.isEmpty) return true;
  if (h == 'localhost' ||
      h.endsWith('.localhost') ||
      h.endsWith('.local') ||
      h.endsWith('.lan') ||
      h.endsWith('.internal') ||
      h.endsWith('.home.arpa')) {
    return true;
  }
  final v4 = RegExp(r'^(\d{1,3})\.(\d{1,3})\.(\d{1,3})\.(\d{1,3})$')
      .firstMatch(h);
  if (v4 != null) {
    final a = int.parse(v4[1]!);
    final b = int.parse(v4[2]!);
    return a == 0 ||
        a == 10 ||
        a == 127 ||
        (a == 100 && b >= 64 && b <= 127) ||
        (a == 169 && b == 254) ||
        (a == 172 && b >= 16 && b <= 31) ||
        (a == 192 && b == 168);
  }
  if (h.contains(':')) {
    // IPv6: loopback, unspecified, unique local, link local, mapped IPv4.
    return h == '::1' ||
        h == '::' ||
        h.startsWith('fc') ||
        h.startsWith('fd') ||
        h.startsWith('fe8') ||
        h.startsWith('fe9') ||
        h.startsWith('fea') ||
        h.startsWith('feb') ||
        h.startsWith('::ffff:');
  }
  // A bare name without a dot is a machine on the local network.
  return !h.contains('.');
}

/// Whether the task's browser may load [uri]: public web pages only.
bool agentBrowserAllows(Uri uri) {
  if (uri.scheme == 'about') return true;
  if (uri.scheme != 'http' && uri.scheme != 'https') return false;
  return !agentBrowserBlocksHost(uri.host);
}

/// The address to load for what the model asked to open: a web address
/// (with `https://` added when missing), or a web search for plain words.
/// Null when it is neither, or not a page the browser may open.
Uri? agentBrowserUri(String input) {
  var text = input.trim();
  if (text.length >= 2) {
    final first = text[0];
    final last = text[text.length - 1];
    if ((first == '"' && last == '"') ||
        (first == "'" && last == "'") ||
        (first == '<' && last == '>')) {
      text = text.substring(1, text.length - 1).trim();
    }
  }
  if (text.isEmpty) return null;
  final hasScheme = RegExp(r'^[a-zA-Z][a-zA-Z0-9+.\-]*:').hasMatch(text) &&
      !RegExp(r'^[^/\s:]+:\d+(/|$)').hasMatch(text);
  if (hasScheme) {
    final uri = Uri.tryParse(text);
    if (uri == null || !uri.hasAuthority) return null;
    return agentBrowserAllows(uri) ? uri : null;
  }
  final looksLikeAddress = !text.contains(RegExp(r'\s')) &&
      RegExp(r'^[^/\s]+\.[^/\s.]{2,}(:\d+)?([/?#].*)?$').hasMatch(text);
  if (looksLikeAddress) {
    final uri = Uri.tryParse('https://$text');
    if (uri == null || !uri.hasAuthority) return null;
    return agentBrowserAllows(uri) ? uri : null;
  }
  if (text.contains('://')) return null;
  return Uri.https('duckduckgo.com', '/', {'q': text});
}

/// The site of [url] as shown to the user: the host without `www.`.
String agentBrowserSite(String url) {
  final host = Uri.tryParse(url)?.host ?? '';
  if (host.isEmpty) return url;
  return host.startsWith('www.') ? host.substring(4) : host;
}

// ── Talking to the page ─────────────────────────────────────────────────────

/// The JSON a page script resolved to. Android hands the string back
/// JSON-encoded once more; iOS hands it back as it is.
Map<String, dynamic>? decodeAgentBrowserResult(Object? result) {
  Object? value = result;
  for (var i = 0; i < 2 && value is String; i++) {
    try {
      value = jsonDecode(value);
    } catch (_) {
      return null;
    }
  }
  return value is Map ? Map<String, dynamic>.from(value) : null;
}

/// The number the model means by `id`: 12, "12" and "[12]" all work.
int? agentBrowserElementId(Object? raw) {
  if (raw is int) return raw > 0 ? raw : null;
  if (raw is double) return raw > 0 ? raw.round() : null;
  final match = RegExp(r'\d+').firstMatch(raw?.toString() ?? '');
  if (match == null) return null;
  final id = int.tryParse(match[0]!);
  return id != null && id > 0 ? id : null;
}

/// What to tell a model that tried to type into something that is not a
/// text field: the fields [pageText] does show, or that one has to be
/// opened first.
String agentBrowserFieldHint(String pageText) {
  final fields = [
    for (final line in pageText.split('\n'))
      if (RegExp(r'^\[\d+\] (input|select)\b').hasMatch(line.trim()))
        line.trim(),
  ];
  if (fields.isEmpty) {
    return 'No text field is showing on this page. Click the button that '
        'opens one first, or open the address of the search results '
        'directly with $kAgentBrowserOpenTool.';
  }
  return 'The text fields on this page are: ${fields.take(6).join('; ')}.';
}

/// What a browser call is, leaving out how it was made, so "the same call
/// again" is recognised: the tool, the element and the text.
String agentBrowserCallSignature(
    String toolName, Map<String, dynamic> arguments) {
  final id = agentBrowserElementId(arguments['id'] ?? arguments['element']);
  final text = (arguments['text'] ??
          arguments['url'] ??
          arguments['direction'] ??
          '')
      .toString()
      .trim()
      .toLowerCase();
  return '$toolName|${id ?? ''}|$text';
}

/// How much page text one view may hold for a model with a context of
/// [contextTokens]: about a sixth of it, so the plan, the tools and the
/// chat still fit. Between 1800 and 7000 characters.
int agentBrowserSnapshotChars(int contextTokens) {
  if (contextTokens <= 0) return 4000;
  final chars = (contextTokens * 0.16 * 3.5).round();
  return chars.clamp(1800, 7000);
}

/// What the model is told about the page after an action.
String formatAgentBrowserSnapshot(Map<String, dynamic> page, {String? note}) {
  final title = (page['title'] ?? '').toString().trim();
  final url = (page['url'] ?? '').toString();
  final text = (page['text'] ?? '').toString().trim();
  final y = (page['y'] as num?)?.toDouble() ?? 0;
  final height = (page['h'] as num?)?.toDouble() ?? 0;
  final view = (page['vh'] as num?)?.toDouble() ?? 0;
  final more = page['more'] == true || (height > 0 && y + view < height - 40);

  final out = StringBuffer();
  if (note != null && note.isNotEmpty) out.writeln(note);
  out.writeln('Page: ${title.isEmpty ? '(no title)' : title}');
  out.writeln('URL: $url');
  if (y > 40 && height > 0) {
    final percent = ((y / height) * 100).round().clamp(1, 99);
    out.writeln('You are $percent% down the page.');
  }
  out.writeln();
  out.writeln(text.isEmpty ? '(The page shows no text.)' : text);
  if (more) {
    out.writeln();
    out.write('[More of the page is below: call $kAgentBrowserScrollTool '
        'with "down" to read on.]');
  }
  return out.toString().trimRight();
}

// ── What the user is shown ──────────────────────────────────────────────────

enum AgentBrowserStepKind { open, click, type, scroll }

/// One thing the browser did, for the window's caption and the chat.
class AgentBrowserStep {
  final AgentBrowserStepKind kind;

  /// The site opened, the label clicked, or the text typed.
  final String detail;

  const AgentBrowserStep(this.kind, this.detail);

  /// The step in a saved tool-call message
  /// (`Tool call: browser_open({...})`), or null.
  static AgentBrowserStep? fromToolCallMessage(String content) {
    final match =
        RegExp(r'^Tool call: (browser_\w+)\((.*)\)$', dotAll: true)
            .firstMatch(content.trim());
    if (match == null) return null;
    Map<String, dynamic> args;
    try {
      final decoded = jsonDecode(match[2]!);
      if (decoded is! Map) return null;
      args = Map<String, dynamic>.from(decoded);
    } catch (_) {
      return null;
    }
    switch (match[1]) {
      case kAgentBrowserOpenTool:
        final raw = (args['url'] ?? '').toString();
        final uri = agentBrowserUri(raw);
        return AgentBrowserStep(
          AgentBrowserStepKind.open,
          uri == null ? raw : uri.toString(),
        );
      case kAgentBrowserClickTool:
        return AgentBrowserStep(
            AgentBrowserStepKind.click, '${args['id'] ?? ''}');
      case kAgentBrowserTypeTool:
        return AgentBrowserStep(
            AgentBrowserStepKind.type, (args['text'] ?? '').toString());
      case kAgentBrowserScrollTool:
        return AgentBrowserStep(AgentBrowserStepKind.scroll,
            (args['direction'] ?? 'down').toString());
    }
    return null;
  }
}

/// Where the browser is about to click, in page coordinates. [seq] changes
/// with every click so the window can replay its ring.
class AgentBrowserHighlight {
  final Rect rect;
  final int seq;

  const AgentBrowserHighlight(this.rect, this.seq);
}

/// The browser of the running task. One page at a time; the window shown
/// to the user listens to it.
class AgentBrowser extends ChangeNotifier {
  AgentBrowser._();

  static final AgentBrowser instance = AgentBrowser._();

  /// The page is laid out like a phone, whatever the device, so sites give
  /// their simple mobile layout.
  static const Size pageSize = Size(390, 720);

  /// Platforms the browser runs on. The Mac is left out until the floating
  /// window has been checked there; tasks on a Mac work without it.
  static bool get isSupported =>
      !kIsWeb && (Platform.isIOS || Platform.isAndroid);

  WebViewController? _controller;
  Completer<void>? _attached;
  Completer<void>? _pageLoad;
  String? _loadError;
  Future<void> _queue = Future<void>.value();
  var _highlightSeq = 0;

  WebViewController? get controller => _controller;

  /// A page is open, so the window is shown.
  bool get active => _controller != null;

  /// Characters of page text per view; set from the model's context size.
  int snapshotChars = 4000;

  bool loading = false;
  String url = '';
  String title = '';

  /// What the browser is doing right now, or null when it waits.
  AgentBrowserStep? current;
  AgentBrowserHighlight? highlight;

  /// The window is enlarged and the user can use the page.
  bool expanded = false;

  /// The task has ended; the window stays only because it is enlarged.
  bool finished = false;

  /// The window has put the page on screen: it has its size now.
  void markAttached() {
    final attached = _attached;
    if (attached != null && !attached.isCompleted) attached.complete();
  }

  void setExpanded(bool value) {
    if (expanded == value) return;
    expanded = value;
    if (!value && finished) {
      close();
      return;
    }
    notifyListeners();
  }

  /// The task is over. The window goes, unless the user has it enlarged:
  /// then it stays until they put it away.
  void endSession() {
    if (!active) return;
    current = null;
    highlight = null;
    if (expanded) {
      finished = true;
      notifyListeners();
    } else {
      close();
    }
  }

  void close() {
    final controller = _controller;
    _controller = null;
    _attached = null;
    _pageLoad = null;
    loading = false;
    url = '';
    title = '';
    current = null;
    highlight = null;
    expanded = false;
    finished = false;
    _lastCall = null;
    _sameFailures = 0;
    notifyListeners();
    // Stop whatever the page was doing; the view itself goes with its widget.
    unawaited(Future<void>(() async {
      try {
        await controller?.loadRequest(Uri.parse('about:blank'));
      } catch (_) {}
    }));
  }

  /// Runs a browser tool and answers the model. Never throws.
  Future<String> run(String toolName, Map<String, dynamic> arguments) {
    final done = Completer<String>();
    _queue = _queue.then((_) async {
      try {
        done.complete(_guardRepeat(
            toolName, arguments, await _run(toolName, arguments)));
      } catch (e) {
        debugPrint('AgentBrowser: $toolName failed: $e');
        done.complete('Error: the browser could not do that ($e).');
      } finally {
        current = null;
        if (active) notifyListeners();
      }
    });
    return done.future;
  }

  String? _lastCall;
  var _sameFailures = 0;

  /// A small model repeats a call that failed, over and over. The second
  /// time it is told so; from the third it gets only that, without the page.
  String _guardRepeat(
      String toolName, Map<String, dynamic> arguments, String result) {
    final call = agentBrowserCallSignature(toolName, arguments);
    final failed = result.startsWith('Error');
    if (!failed) {
      _lastCall = null;
      _sameFailures = 0;
      return result;
    }
    if (call == _lastCall) {
      _sameFailures++;
    } else {
      _lastCall = call;
      _sameFailures = 1;
    }
    if (_sameFailures < 2) return result;
    const stop = 'You already made exactly this call and it failed. Do not '
        'make it again. Do something different: click another [n], open '
        'another address with $kAgentBrowserOpenTool, or mark the step '
        'failed and go on.';
    return _sameFailures == 2 ? '$stop\n\n$result' : 'Error: $stop';
  }

  Future<String> _run(String toolName, Map<String, dynamic> arguments) async {
    if (!isSupported) return 'Error: the browser is not available here.';
    switch (toolName) {
      case kAgentBrowserOpenTool:
        return _open((arguments['url'] ??
                arguments['query'] ??
                arguments['address'] ??
                '')
            .toString());
      case kAgentBrowserClickTool:
        return _click(arguments['id'] ?? arguments['element']);
      case kAgentBrowserTypeTool:
        return _type(
          arguments['id'] ?? arguments['element'],
          (arguments['text'] ?? arguments['value'] ?? '').toString(),
          submit: arguments['submit'] == true || arguments['submit'] == 'true',
        );
      case kAgentBrowserScrollTool:
        return _scroll((arguments['direction'] ?? 'down').toString());
    }
    return 'Error: Unknown tool "$toolName"';
  }

  void _begin(AgentBrowserStepKind kind, String detail) {
    current = AgentBrowserStep(kind, detail);
    notifyListeners();
  }

  Future<WebViewController> _session() async {
    final existing = _controller;
    if (existing != null && !finished) return existing;
    if (existing != null) close();

    final controller = WebViewController(
      // A page gets no camera, microphone or location from a task.
      onPermissionRequest: (request) => request.deny(),
    );
    await controller.setJavaScriptMode(JavaScriptMode.unrestricted);
    await controller.setBackgroundColor(const Color(0xFFFFFFFF));
    await controller.setNavigationDelegate(NavigationDelegate(
      onNavigationRequest: (request) {
        final uri = Uri.tryParse(request.url);
        // Other apps' links (tel:, intent:, itms:) and the local network
        // are not for a task to open.
        if (uri == null || !agentBrowserAllows(uri)) {
          debugPrint('AgentBrowser: blocked ${request.url}');
          return NavigationDecision.prevent;
        }
        return NavigationDecision.navigate;
      },
      onPageStarted: (pageUrl) {
        if (_controller != controller) return;
        loading = true;
        if (pageUrl.startsWith('http')) url = pageUrl;
        if (_pageLoad == null || _pageLoad!.isCompleted) {
          _pageLoad = Completer<void>();
        }
        notifyListeners();
      },
      onPageFinished: (pageUrl) async {
        if (_controller != controller) return;
        loading = false;
        if (pageUrl.startsWith('http')) url = pageUrl;
        final load = _pageLoad;
        if (load != null && !load.isCompleted) load.complete();
        try {
          title = await controller.getTitle() ?? '';
        } catch (_) {}
        if (_controller == controller) notifyListeners();
      },
      onWebResourceError: (error) {
        if (_controller != controller || error.isForMainFrame != true) return;
        _loadError = error.description;
        loading = false;
        final load = _pageLoad;
        if (load != null && !load.isCompleted) load.complete();
        notifyListeners();
      },
    ));
    // A page's alert must not hold the task up.
    await controller.setOnJavaScriptAlertDialog((_) async {});
    await controller.setOnJavaScriptConfirmDialog((_) async => true);
    await controller.setOnJavaScriptTextInputDialog((_) async => '');

    _controller = controller;
    _attached = Completer<void>();
    finished = false;
    notifyListeners();
    // The page needs its size before it loads, and gets it when the window
    // is on screen.
    await _attached!.future
        .timeout(const Duration(seconds: 3), onTimeout: () {});
    return controller;
  }

  Future<Map<String, dynamic>?> _js(String script) async {
    final controller = _controller;
    if (controller == null) return null;
    try {
      final result = await controller
          .runJavaScriptReturningResult(script)
          .timeout(const Duration(seconds: 6));
      return decodeAgentBrowserResult(result);
    } catch (e) {
      debugPrint('AgentBrowser: script failed: $e');
      return null;
    }
  }

  /// Waits until the page has loaded and stopped changing, within [max].
  Future<void> _settle({Duration max = const Duration(seconds: 6)}) async {
    final watch = Stopwatch()..start();
    Object? last;
    var quiet = 0;
    while (watch.elapsed < max && _controller != null) {
      await Future<void>.delayed(const Duration(milliseconds: 250));
      final state = await _js(kAgentBrowserSettleScript);
      if (state == null) continue;
      final ready = state['r'] == 'complete' ||
          (state['r'] == 'interactive' &&
              watch.elapsed > const Duration(seconds: 2));
      if (ready && state['m'] == last) {
        if (++quiet >= 2) return;
      } else {
        quiet = 0;
      }
      last = state['m'];
    }
  }

  /// Waits for a page load an action may have started.
  Future<void> _awaitNavigation() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    if (!loading) return;
    await _pageLoad?.future
        .timeout(const Duration(seconds: 15), onTimeout: () {});
  }

  Future<String> _snapshot({
    String? note,
    String Function(String pageText)? noteFor,
  }) async {
    final page = await _js(agentBrowserSnapshotScript(maxChars: snapshotChars));
    if (page == null) {
      return 'Error: the page could not be read. It may still be loading: '
          'try $kAgentBrowserScrollTool, or open another page.';
    }
    final pageUrl = (page['url'] ?? '').toString();
    if (pageUrl.startsWith('http')) url = pageUrl;
    title = (page['title'] ?? title).toString();
    notifyListeners();
    return formatAgentBrowserSnapshot(
      page,
      note: noteFor != null
          ? noteFor((page['text'] ?? '').toString())
          : note,
    );
  }

  Future<String> _open(String input) async {
    final uri = agentBrowserUri(input);
    if (uri == null) {
      return 'Error: "$input" is not a web page the browser can open. Give '
          'a full public address such as https://example.com, or words to '
          'search for.';
    }
    final controller = await _session();
    _begin(AgentBrowserStepKind.open, uri.toString());
    _loadError = null;
    _pageLoad = Completer<void>();
    loading = true;
    url = uri.toString();
    title = '';
    notifyListeners();
    await controller.loadRequest(uri);
    await _pageLoad!.future
        .timeout(const Duration(seconds: 20), onTimeout: () {});
    final error = _loadError;
    if (error != null) {
      loading = false;
      notifyListeners();
      return 'Error: $uri could not be loaded ($error). Try another '
          'address.';
    }
    await _settle();
    return _snapshot();
  }

  Future<String> _click(Object? rawId) async {
    final id = agentBrowserElementId(rawId);
    if (id == null) {
      return 'Error: give the number shown in [n] of what to click.';
    }
    if (_controller == null || finished) {
      return 'Error: no page is open. Call $kAgentBrowserOpenTool first.';
    }
    final where = await _js(agentBrowserLocateScript(id));
    if (where == null || where['error'] != null) {
      return _snapshot(
          note: 'Error: [$id] is not on the page any more. This is the '
              'page now:');
    }
    _begin(AgentBrowserStepKind.click, (where['label'] ?? '').toString());
    _showHighlight(where);
    // Long enough for the user to see where the click lands.
    await Future<void>.delayed(const Duration(milliseconds: 550));
    final result = await _js(agentBrowserClickScript(id));
    if (result == null || result['error'] != null) {
      return _snapshot(
          note: 'Error: [$id] could not be clicked. This is the page now:');
    }
    await _awaitNavigation();
    await _settle();
    return _snapshot();
  }

  Future<String> _type(Object? rawId, String text,
      {required bool submit}) async {
    final id = agentBrowserElementId(rawId);
    if (id == null) {
      return 'Error: give the number shown in [n] of the field to type in.';
    }
    if (_controller == null || finished) {
      return 'Error: no page is open. Call $kAgentBrowserOpenTool first.';
    }
    final where = await _js(agentBrowserLocateScript(id));
    if (where == null || where['error'] != null) {
      return _snapshot(
          note: 'Error: [$id] is not on the page any more. This is the '
              'page now:');
    }
    _begin(AgentBrowserStepKind.type, text);
    _showHighlight(where);
    await Future<void>.delayed(const Duration(milliseconds: 450));
    final result = await _js(agentBrowserTypeScript(id, text, submit: submit));
    final error = result?['error'];
    if (result == null || error != null) {
      if (error == 'field') {
        return _snapshot(
          noteFor: (pageText) =>
              'Error: [$id] is not a field you can type in. '
              '${agentBrowserFieldHint(pageText)} This is the page now:',
        );
      }
      final why = error == 'option'
          ? '[$id] has no option like "$text".'
          : '[$id] could not be filled in.';
      return _snapshot(note: 'Error: $why This is the page now:');
    }
    if (submit) await _awaitNavigation();
    await _settle(max: const Duration(seconds: 4));
    return _snapshot();
  }

  Future<String> _scroll(String direction) async {
    const known = {'down', 'up', 'top', 'bottom'};
    final dir = known.contains(direction.toLowerCase())
        ? direction.toLowerCase()
        : 'down';
    if (_controller == null || finished) {
      return 'Error: no page is open. Call $kAgentBrowserOpenTool first.';
    }
    _begin(AgentBrowserStepKind.scroll, dir);
    final result = await _js(agentBrowserScrollScript(dir));
    await _settle(max: const Duration(seconds: 3));
    final note = result != null && result['moved'] == false
        ? 'The page did not scroll: this is all of it.'
        : null;
    return _snapshot(note: note);
  }

  void _showHighlight(Map<String, dynamic> where) {
    double n(String key) => (where[key] as num?)?.toDouble() ?? 0;
    final rect = Rect.fromLTWH(n('x'), n('y'), n('w'), n('h'));
    if (rect.width <= 0 || rect.height <= 0) return;
    highlight = AgentBrowserHighlight(rect, ++_highlightSeq);
    notifyListeners();
  }
}

/// The status line for a browser tool call, shown while it runs.
String agentBrowserStatus(String toolName, Map<String, dynamic> arguments) {
  switch (toolName) {
    case kAgentBrowserOpenTool:
      final uri = agentBrowserUri((arguments['url'] ?? '').toString());
      final site = uri == null
          ? ''
          : uri.host == 'duckduckgo.com' && uri.queryParameters['q'] != null
              ? '"${uri.queryParameters['q']}"'
              : agentBrowserSite(uri.toString());
      return site.isEmpty ? '🌐 Opening a page…' : '🌐 Opening $site…';
    case kAgentBrowserClickTool:
      return '🌐 Clicking on the page…';
    case kAgentBrowserTypeTool:
      return '🌐 Typing on the page…';
    case kAgentBrowserScrollTool:
      return '🌐 Reading on…';
  }
  return '🌐 Browsing…';
}
