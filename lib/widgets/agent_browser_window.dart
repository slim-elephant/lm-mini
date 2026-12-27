import 'package:lm_mini/utils/safe_launch.dart';
import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

import '../agent/agent_browser.dart';
import '../l10n/app_localizations.dart';
import 'agent_plan_card.dart' show agentAccent;

/// What a browser step reads as: "Opening booking.com", "Clicking Search".
String agentBrowserStepLabel(AppLocalizations l10n, AgentBrowserStep step) {
  switch (step.kind) {
    case AgentBrowserStepKind.open:
      final uri = Uri.tryParse(step.detail);
      final query = uri?.host == 'duckduckgo.com'
          ? uri!.queryParameters['q']
          : null;
      if (query != null && query.isNotEmpty) {
        return l10n.agentBrowserSearching('“$query”');
      }
      return l10n.agentBrowserOpening(agentBrowserSite(step.detail));
    case AgentBrowserStepKind.click:
      final label = step.detail.trim();
      // A saved step only knows the number that was clicked.
      if (label.isEmpty || int.tryParse(label) != null) {
        return l10n.agentBrowserClickingPlain;
      }
      return l10n.agentBrowserClicking('“$label”');
    case AgentBrowserStepKind.type:
      return l10n.agentBrowserTyping('“${step.detail.trim()}”');
    case AgentBrowserStepKind.scroll:
      return l10n.agentBrowserScrolling;
  }
}

IconData agentBrowserStepIcon(AgentBrowserStepKind kind) {
  switch (kind) {
    case AgentBrowserStepKind.open:
      return Icons.public_rounded;
    case AgentBrowserStepKind.click:
      return Icons.touch_app_rounded;
    case AgentBrowserStepKind.type:
      return Icons.keyboard_alt_outlined;
    case AgentBrowserStepKind.scroll:
      return Icons.swap_vert_rounded;
  }
}

/// The browser of the running task, floating over every screen: a small
/// live view of the page the task is on, with what it is doing underneath.
/// Tap it to enlarge it and use the page yourself; drag it out of the way.
///
/// It sits above the app's navigator, so it stays on screen (and the page
/// keeps its size) whatever screen the user moves to while the task runs.
class AgentBrowserHost extends StatefulWidget {
  const AgentBrowserHost({super.key});

  @override
  State<AgentBrowserHost> createState() => _AgentBrowserHostState();
}

class _AgentBrowserHostState extends State<AgentBrowserHost> {
  static const double _miniWidth = 122;
  static const double _miniHeader = 24;
  static const double _miniFooter = 26;
  static const double _bigHeader = 44;
  static const double _bigFooter = 58;
  static const double _margin = 12;

  final AgentBrowser _browser = AgentBrowser.instance;

  /// Top-left of the small window, once the user has dragged it.
  Offset? _miniAt;
  Object? _attachedFor;

  @override
  void initState() {
    super.initState();
    _browser.addListener(_onBrowser);
  }

  @override
  void dispose() {
    _browser.removeListener(_onBrowser);
    super.dispose();
  }

  void _onBrowser() {
    if (mounted) setState(() {});
  }

  /// Tells the browser its page is on screen, shortly after it first is.
  void _noteAttached(Object controller) {
    if (_attachedFor == controller) return;
    _attachedFor = controller;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Timer(const Duration(milliseconds: 180), _browser.markAttached);
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = _browser.controller;
    if (controller == null) {
      _attachedFor = null;
      return const SizedBox.shrink();
    }
    _noteAttached(controller);

    final media = MediaQuery.of(context);
    final screen = media.size;
    final safe = media.padding;
    final expanded = _browser.expanded;
    const page = AgentBrowser.pageSize;

    // Small window: the page at a fixed width.
    final miniSize = Size(
      _miniWidth,
      _miniHeader + _miniWidth * page.height / page.width + _miniFooter,
    );
    final maxLeft = math.max(_margin, screen.width - miniSize.width - _margin);
    final maxTop = math.max(
        safe.top + _margin,
        screen.height -
            miniSize.height -
            safe.bottom -
            media.viewInsets.bottom -
            _margin);
    final wanted = _miniAt ?? Offset(maxLeft, safe.top + 84);
    final miniAt = Offset(
      wanted.dx.clamp(_margin, maxLeft),
      wanted.dy.clamp(safe.top + _margin, maxTop),
    );

    // Large window: as big as the screen allows, the page in proportion.
    final roomWidth = screen.width - _margin * 2;
    final roomHeight = screen.height -
        safe.top -
        safe.bottom -
        media.viewInsets.bottom -
        _margin * 2 -
        _bigHeader -
        _bigFooter;
    final scale = math.max(
        0.3,
        math.min(1.15,
            math.min(roomWidth / page.width, roomHeight / page.height)));
    final bigSize = Size(
      page.width * scale,
      _bigHeader + page.height * scale + _bigFooter,
    );
    final bigAt = Offset(
      (screen.width - bigSize.width) / 2,
      safe.top +
          _margin +
          math.max(0, (roomHeight - page.height * scale) / 2),
    );

    final at = expanded ? bigAt : miniAt;
    final size = expanded ? bigSize : miniSize;

    return MediaQuery.withNoTextScaling(
      child: Stack(
        children: [
          if (expanded)
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => _browser.setExpanded(false),
                child: const ColoredBox(color: Color(0x8A000000)),
              ),
            ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 260),
            curve: Curves.easeOutCubic,
            left: at.dx,
            top: at.dy,
            width: size.width,
            height: size.height,
            child: _window(context, controller, expanded, miniAt),
          ),
        ],
      ),
    );
  }

  Widget _window(BuildContext context, WebViewController controller,
      bool expanded, Offset miniAt) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context);
    final accent = agentAccent(theme.brightness);
    final scheme = theme.colorScheme;
    final surface =
        Color.alphaBlend(accent.withValues(alpha: 0.06), scheme.surface);
    final onSurface = scheme.onSurface;
    const page = AgentBrowser.pageSize;
    final highlight = _browser.highlight;

    final window = Material(
      color: surface,
      elevation: expanded ? 18 : 10,
      shadowColor: Colors.black.withValues(alpha: 0.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(expanded ? 20 : 14),
        side: BorderSide(
            color: accent.withValues(alpha: 0.55), width: expanded ? 1.2 : 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          _header(l10n, expanded, accent, onSurface),
          SizedBox(
            height: 2,
            child: _browser.loading
                ? LinearProgressIndicator(
                    minHeight: 2,
                    color: accent,
                    backgroundColor: accent.withValues(alpha: 0.15),
                  )
                : ColoredBox(color: onSurface.withValues(alpha: 0.08)),
          ),
          Expanded(
            child: ColoredBox(
              color: Colors.white,
              child: FittedBox(
                fit: BoxFit.contain,
                alignment: Alignment.topCenter,
                child: SizedBox(
                  width: page.width,
                  height: page.height,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        // The small window is a picture to watch; the large
                        // one is a page to use.
                        child: IgnorePointer(
                          ignoring: !expanded,
                          child: WebViewWidget(
                            key: ObjectKey(controller),
                            controller: controller,
                          ),
                        ),
                      ),
                      if (highlight != null)
                        _ClickRing(
                          key: ValueKey(highlight.seq),
                          rect: highlight.rect,
                          color: accent,
                          // Drawn in page pixels, so thicker when small.
                          stroke: expanded ? 3 : 9,
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          _footer(l10n, expanded, accent, onSurface),
        ],
      ),
    );

    if (expanded) return window;
    return Semantics(
      button: true,
      label: l10n.agentBrowserLarger,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => _browser.setExpanded(true),
        onPanUpdate: (details) =>
            setState(() => _miniAt = (_miniAt ?? miniAt) + details.delta),
        onPanStart: (_) => _miniAt ??= miniAt,
        child: window,
      ),
    );
  }

  Widget _header(
      AppLocalizations l10n, bool expanded, Color accent, Color onSurface) {
    final site = agentBrowserSite(_browser.url);
    final secure = _browser.url.startsWith('https://');
    final title = _browser.title.trim();
    return SizedBox(
      height: expanded ? _bigHeader : _miniHeader,
      child: Padding(
        padding: EdgeInsets.only(left: expanded ? 14 : 7, right: 4),
        child: Row(
          children: [
            Icon(
              secure ? Icons.lock_rounded : Icons.public_rounded,
              size: expanded ? 14 : 10,
              color: accent,
            ),
            SizedBox(width: expanded ? 8 : 4),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    site.isEmpty ? '…' : site,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: onSurface,
                      fontSize: expanded ? 13.5 : 10,
                      fontWeight: FontWeight.w600,
                      height: 1.15,
                    ),
                  ),
                  if (expanded && title.isNotEmpty)
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: onSurface.withValues(alpha: 0.6),
                        fontSize: 11,
                        height: 1.2,
                      ),
                    ),
                ],
              ),
            ),
            if (expanded) ...[
              if (_browser.url.startsWith('http'))
                _HeaderButton(
                  icon: Icons.open_in_new_rounded,
                  label: l10n.agentBrowserOpenExternal,
                  color: onSurface,
                  onTap: () => safeLaunchUrl(Uri.parse(_browser.url),
                      mode: LaunchMode.externalApplication),
                ),
              _HeaderButton(
                icon: _browser.finished
                    ? Icons.close_rounded
                    : Icons.close_fullscreen_rounded,
                label: l10n.agentBrowserSmaller,
                color: onSurface,
                onTap: () => _browser.setExpanded(false),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _footer(
      AppLocalizations l10n, bool expanded, Color accent, Color onSurface) {
    final step = _browser.current;
    final IconData icon;
    final String text;
    if (_browser.finished) {
      icon = Icons.check_circle_rounded;
      text = l10n.agentBrowserDone;
    } else if (step != null) {
      icon = agentBrowserStepIcon(step.kind);
      text = agentBrowserStepLabel(l10n, step);
    } else {
      icon = Icons.auto_stories_outlined;
      text = l10n.agentBrowserReading;
    }
    return SizedBox(
      height: expanded ? _bigFooter : _miniFooter,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: expanded ? 14 : 7),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, size: expanded ? 16 : 11, color: accent),
                SizedBox(width: expanded ? 8 : 4),
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 180),
                    layoutBuilder: (current, previous) => Stack(
                      alignment: Alignment.centerLeft,
                      children: [...previous, if (current != null) current],
                    ),
                    child: Text(
                      text,
                      key: ValueKey(text),
                      maxLines: _browser.finished && expanded ? 2 : 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: onSurface,
                        fontSize: expanded ? 13 : 9.5,
                        fontWeight: FontWeight.w600,
                        height: 1.2,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            if (expanded && !_browser.finished) ...[
              const SizedBox(height: 3),
              Text(
                l10n.agentBrowserTakeOver,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  color: onSurface.withValues(alpha: 0.6),
                  fontSize: 11,
                  height: 1.2,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _HeaderButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _HeaderButton({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // No Tooltip: this window sits above the navigator, where there is no
    // overlay for one to open in.
    return Semantics(
      button: true,
      label: label,
      child: InkResponse(
        onTap: onTap,
        radius: 20,
        child: SizedBox(
          width: 40,
          height: 40,
          child: Icon(icon, size: 19, color: color.withValues(alpha: 0.8)),
        ),
      ),
    );
  }
}

/// Marks where the task clicks or types: a ring that closes in on the
/// element, then a frame around it that fades.
class _ClickRing extends StatelessWidget {
  final Rect rect;
  final Color color;
  final double stroke;

  const _ClickRing({
    super.key,
    required this.rect,
    required this.color,
    required this.stroke,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: IgnorePointer(
        child: TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 1100),
          builder: (context, t, _) => CustomPaint(
            painter: _ClickRingPainter(rect, color, stroke, t),
          ),
        ),
      ),
    );
  }
}

class _ClickRingPainter extends CustomPainter {
  final Rect rect;
  final Color color;
  final double stroke;
  final double t;

  _ClickRingPainter(this.rect, this.color, this.stroke, this.t);

  @override
  void paint(Canvas canvas, Size size) {
    final target = rect.intersect(Offset.zero & size);
    if (target.isEmpty) return;
    // Fades out over the last third.
    final fade = t < 0.66 ? 1.0 : (1 - (t - 0.66) / 0.34).clamp(0.0, 1.0);

    final frame = RRect.fromRectAndRadius(
        target.inflate(4 + stroke / 2), const Radius.circular(10));
    canvas.drawRRect(
      frame,
      Paint()..color = color.withValues(alpha: 0.20 * fade),
    );
    canvas.drawRRect(
      frame,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke
        ..color = color.withValues(alpha: 0.95 * fade),
    );

    // A ring closing in, so the eye finds a small target in a small view.
    final close = Curves.easeOutCubic.transform((t / 0.5).clamp(0.0, 1.0));
    if (close < 1) {
      final start = math.max(110.0, target.longestSide);
      final end = math.max(18.0, target.shortestSide / 2);
      canvas.drawCircle(
        target.center,
        start + (end - start) * close,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = stroke
          ..color = color.withValues(alpha: 0.75 * (1 - close * 0.4)),
      );
    }
  }

  @override
  bool shouldRepaint(_ClickRingPainter old) =>
      old.t != t || old.rect != rect || old.stroke != stroke;
}
