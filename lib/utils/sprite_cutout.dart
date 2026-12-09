import 'dart:collection';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

/// Turns a character picture on a plain backdrop into a cut-out sprite, and
/// prepares cut-out sprites for use as a reference picture.
///
/// The backdrop is found from the picture's border and removed by filling
/// inward from the edges, so areas of the same colour inside the figure (a
/// white shirt on a white backdrop) are kept as long as an outline separates
/// them from the edge.
class SpriteCutout {
  SpriteCutout._();

  /// How close to the backdrop colour a pixel must be to count as backdrop.
  static const double _tolerance = 40;

  /// Looser limit for pixels that continue a smooth gradient or soft shadow
  /// from a neighbouring backdrop pixel.
  static const double _gradientTolerance = 96;
  static const double _stepTolerance = 9;

  /// Two pixels this close in colour have no line or edge between them.
  static const double _flatTolerance = 20;

  /// Outline share of the last cut, for tuning [_maxOutlineShare].
  @visibleForTesting
  static double debugLastOutlineShare = 0;

  /// Largest share of the removed area that may lie on its own outline.
  static const double _maxOutlineShare = 0.06;

  /// An enclosed gap must match the backdrop this closely to be cleared.
  static const double _pocketTolerance = 10;
  static const double _pocketMeanTolerance = 4;

  /// Returns PNG bytes with the plain backdrop made transparent, or null
  /// when the picture has no plain backdrop to remove (busy scene, already
  /// transparent, or the fill would take almost everything or nothing).
  static Future<Uint8List?> removePlainBackground(Uint8List bytes) =>
      compute(removePlainBackgroundSync, bytes);

  /// Whether [bytes] already has its background removed: a real share of
  /// it is see-through. (A picture can carry an alpha channel that is
  /// opaque everywhere; that one still needs cutting out.)
  static Future<bool> isCutOut(Uint8List bytes) => compute(isCutOutSync, bytes);

  @visibleForTesting
  static bool isCutOutSync(Uint8List bytes) {
    final image = _decode(bytes);
    if (image == null || !image.hasAlpha) return false;
    var clear = 0;
    final max = image.maxChannelValue;
    for (final p in image) {
      if (p.a <= max * 0.05) clear++;
    }
    return clear >= image.width * image.height * 0.03;
  }

  /// Returns PNG bytes of [bytes] over white, for image servers that would
  /// read transparency as black. Opaque pictures are returned unchanged.
  static Future<Uint8List> flattenOnWhite(Uint8List bytes) =>
      compute(flattenOnWhiteSync, bytes);

  /// Decodes a picture; null for anything that isn't one (the decoder
  /// throws on some damaged files instead of returning null).
  static img.Image? _decode(Uint8List bytes) {
    try {
      return img.decodeImage(bytes);
    } catch (_) {
      return null;
    }
  }

  static double _dist(int r, int g, int b, int r2, int g2, int b2) {
    final dr = r - r2, dg = g - g2, db = b - b2;
    return math.sqrt((dr * dr + dg * dg + db * db).toDouble());
  }

  @visibleForTesting
  static Uint8List? removePlainBackgroundSync(Uint8List bytes) {
    final decoded = _decode(bytes);
    if (decoded == null) return null;
    final image = decoded.convert(numChannels: 4);
    final w = image.width, h = image.height;
    if (w < 8 || h < 8) return null;

    // Border pixels: the backdrop is whatever colour most of them share.
    final border = <int>[];
    for (var x = 0; x < w; x++) {
      border
        ..add(x)
        ..add((h - 1) * w + x);
    }
    for (var y = 1; y < h - 1; y++) {
      border
        ..add(y * w)
        ..add(y * w + w - 1);
    }
    final rs = <int>[], gs = <int>[], bs = <int>[];
    var transparentBorder = 0;
    for (final i in border) {
      final p = image.getPixel(i % w, i ~/ w);
      if (p.a < 128) {
        transparentBorder++;
        continue;
      }
      rs.add(p.r.toInt());
      gs.add(p.g.toInt());
      bs.add(p.b.toInt());
    }
    // Already a cut-out.
    if (transparentBorder > border.length ~/ 2) return null;
    rs.sort();
    gs.sort();
    bs.sort();
    final br = rs[rs.length ~/ 2], bg = gs[gs.length ~/ 2];
    final bb = bs[bs.length ~/ 2];

    // A figure usually touches the bottom edge, so the border never matches
    // completely; a busy scene matches hardly at all.
    var matching = 0;
    for (final i in border) {
      final p = image.getPixel(i % w, i ~/ w);
      if (_dist(p.r.toInt(), p.g.toInt(), p.b.toInt(), br, bg, bb) <
          _gradientTolerance) {
        matching++;
      }
    }
    if (matching < border.length * 0.55) return null;

    // Flat pixels have no line or edge within two pixels. The fill only
    // travels through flat pixels, so even a thin or faint outline is a
    // barrier five pixels wide, and a bright highlight just inside it (skin,
    // a white collar) isn't reached.
    final area = w * h;
    final rgb = Uint8List(area * 3);
    for (final p in image) {
      final o = (p.y * w + p.x) * 3;
      rgb[o] = p.r.toInt();
      rgb[o + 1] = p.g.toInt();
      rgb[o + 2] = p.b.toInt();
    }
    // Generated backdrops carry fine grain. Decisions are made on a lightly
    // blurred copy, so grain doesn't read as edges; the picture itself is
    // left sharp.
    final sharp = Uint8List.fromList(rgb);
    for (var y = 0; y < h; y++) {
      for (var x = 0; x < w; x++) {
        var r = 0, g = 0, b = 0, n = 0;
        for (var dy = -1; dy <= 1; dy++) {
          final ny = y + dy;
          if (ny < 0 || ny >= h) continue;
          for (var dx = -1; dx <= 1; dx++) {
            final nx = x + dx;
            if (nx < 0 || nx >= w) continue;
            final o = (ny * w + nx) * 3;
            r += sharp[o];
            g += sharp[o + 1];
            b += sharp[o + 2];
            n++;
          }
        }
        final o = (y * w + x) * 3;
        rgb[o] = r ~/ n;
        rgb[o + 1] = g ~/ n;
        rgb[o + 2] = b ~/ n;
      }
    }
    double between(int i, int j) => _dist(rgb[i * 3], rgb[i * 3 + 1],
        rgb[i * 3 + 2], rgb[j * 3], rgb[j * 3 + 1], rgb[j * 3 + 2]);
    double toBackdrop(int i) =>
        _dist(rgb[i * 3], rgb[i * 3 + 1], rgb[i * 3 + 2], br, bg, bb);

    const offsets = [
      [1, 0], [-1, 0], [0, 1], [0, -1], //
      [2, 0], [-2, 0], [0, 2], [0, -2],
      [2, 2], [-2, 2], [2, -2], [-2, -2],
    ];
    final flat = Uint8List(area);
    for (var y = 0; y < h; y++) {
      for (var x = 0; x < w; x++) {
        final i = y * w + x;
        var ok = true;
        for (final o in offsets) {
          final nx = x + o[0], ny = y + o[1];
          if (nx < 0 || ny < 0 || nx >= w || ny >= h) continue;
          if (between(i, ny * w + nx) >= _flatTolerance) {
            ok = false;
            break;
          }
        }
        if (ok) flat[i] = 1;
      }
    }

    final isBg = Uint8List(area);
    final queue = Queue<int>();
    for (final i in border) {
      if (isBg[i] == 0 && flat[i] != 0 && toBackdrop(i) < _tolerance) {
        isBg[i] = 1;
        queue.add(i);
      }
    }
    while (queue.isNotEmpty) {
      final i = queue.removeFirst();
      final x = i % w, y = i ~/ w;
      void visit(int nx, int ny) {
        if (nx < 0 || ny < 0 || nx >= w || ny >= h) return;
        final ni = ny * w + nx;
        if (isBg[ni] != 0 || flat[ni] == 0) return;
        final d = toBackdrop(ni);
        final follows =
            d < _gradientTolerance && between(ni, i) < _stepTolerance;
        if (d < _tolerance || follows) {
          isBg[ni] = 1;
          queue.add(ni);
        }
      }

      visit(x + 1, y);
      visit(x - 1, y);
      visit(x, y + 1);
      visit(x, y - 1);
    }

    // Take back the band next to outlines that flatness kept the fill out
    // of: backdrop-coloured pixels within a few steps of the filled area.
    var frontier = <int>[
      for (var i = 0; i < area; i++)
        if (isBg[i] != 0) i,
    ];
    for (var step = 0; step < 3 && frontier.isNotEmpty; step++) {
      final next = <int>[];
      for (final i in frontier) {
        final x = i % w, y = i ~/ w;
        void grow(int nx, int ny) {
          if (nx < 0 || ny < 0 || nx >= w || ny >= h) return;
          final ni = ny * w + nx;
          if (isBg[ni] != 0) return;
          final d = toBackdrop(ni);
          final follows =
              d < _gradientTolerance && between(ni, i) < _stepTolerance;
          if (d < _tolerance || follows) {
            isBg[ni] = 1;
            next.add(ni);
          }
        }

        grow(x + 1, y);
        grow(x - 1, y);
        grow(x, y + 1);
        grow(x, y - 1);
      }
      frontier = next;
    }

    _clearPockets(image, isBg, br, bg, bb);

    var removed = 0;
    for (final v in isBg) {
      removed += v;
    }
    final share = removed / (w * h);
    if (share < 0.08 || share > 0.93) return null;

    // A clean cut has one smooth outline. When the backdrop is too noisy to
    // follow, the removed area comes out ragged, full of holes; leaving the
    // picture whole looks better than that.
    var ragged = 0;
    for (var y = 0; y < h; y++) {
      for (var x = 0; x < w; x++) {
        final i = y * w + x;
        if (isBg[i] == 0) continue;
        if ((x > 0 && isBg[i - 1] == 0) ||
            (x < w - 1 && isBg[i + 1] == 0) ||
            (y > 0 && isBg[i - w] == 0) ||
            (y < h - 1 && isBg[i + w] == 0)) {
          ragged++;
        }
      }
    }
    debugLastOutlineShare = ragged / removed;
    if (ragged / removed > _maxOutlineShare) return null;

    for (var y = 0; y < h; y++) {
      for (var x = 0; x < w; x++) {
        final i = y * w + x;
        final p = image.getPixel(x, y);
        if (isBg[i] != 0) {
          p.a = 0;
          continue;
        }
        // Soften the outline: edge pixels blend with the backdrop, so they
        // fade by how much backdrop colour they carry.
        final onEdge = (x > 0 && isBg[i - 1] != 0) ||
            (x < w - 1 && isBg[i + 1] != 0) ||
            (y > 0 && isBg[i - w] != 0) ||
            (y < h - 1 && isBg[i + w] != 0);
        if (onEdge) {
          final d = _dist(p.r.toInt(), p.g.toInt(), p.b.toInt(), br, bg, bb);
          final alpha = (d / (_tolerance * 2)).clamp(0.35, 1.0);
          p.a = (p.a * alpha).round();
        }
      }
    }
    return Uint8List.fromList(img.encodePng(image));
  }

  /// Backdrop showing through gaps the edge fill can't reach, such as
  /// between strands of hair. A gap is cleared when it is the exact backdrop
  /// colour, small, and close to the outline. That keeps a white shirt
  /// (large) and the whites of the eyes (deep inside the figure).
  static void _clearPockets(
    img.Image image,
    Uint8List isBg,
    int br,
    int bg,
    int bb,
  ) {
    final w = image.width, h = image.height;
    final area = w * h;
    final minSize = math.max(12, (area * 0.00008).round());
    final maxSize = (area * 0.01).round();
    final reach = math.max(8, (w * 0.06).round());

    // Pixels within [reach] of the removed backdrop.
    final nearOutline = Uint8List(area);
    var frontier = <int>[
      for (var i = 0; i < area; i++)
        if (isBg[i] != 0) i,
    ];
    for (var step = 0; step < reach && frontier.isNotEmpty; step++) {
      final next = <int>[];
      for (final i in frontier) {
        final x = i % w, y = i ~/ w;
        void mark(int ni) {
          if (isBg[ni] != 0 || nearOutline[ni] != 0) return;
          nearOutline[ni] = 1;
          next.add(ni);
        }

        if (x > 0) mark(i - 1);
        if (x < w - 1) mark(i + 1);
        if (y > 0) mark(i - w);
        if (y < h - 1) mark(i + w);
      }
      frontier = next;
    }

    double toBackdrop(int i) {
      final p = image.getPixel(i % w, i ~/ w);
      return _dist(p.r.toInt(), p.g.toInt(), p.b.toInt(), br, bg, bb);
    }

    final seen = Uint8List(area);
    for (var start = 0; start < area; start++) {
      if (seen[start] != 0 || isBg[start] != 0) continue;
      if (toBackdrop(start) >= _pocketTolerance) continue;
      final pocket = <int>[start];
      seen[start] = 1;
      var touchesOutline = false;
      for (var head = 0; head < pocket.length; head++) {
        final i = pocket[head];
        if (nearOutline[i] != 0) touchesOutline = true;
        final x = i % w, y = i ~/ w;
        void visit(int ni) {
          if (seen[ni] != 0 || isBg[ni] != 0) return;
          if (toBackdrop(ni) >= _pocketTolerance) return;
          seen[ni] = 1;
          pocket.add(ni);
        }

        if (x > 0) visit(i - 1);
        if (x < w - 1) visit(i + 1);
        if (y > 0) visit(i - w);
        if (y < h - 1) visit(i + w);
      }
      if (!touchesOutline ||
          pocket.length < minSize ||
          pocket.length > maxSize) {
        continue;
      }
      // On average the gap must be the backdrop's own colour. A highlight
      // on skin or hair is usually a shade brighter or warmer than it.
      var sr = 0, sg = 0, sb = 0;
      for (final i in pocket) {
        final p = image.getPixel(i % w, i ~/ w);
        sr += p.r.toInt();
        sg += p.g.toInt();
        sb += p.b.toInt();
      }
      final n = pocket.length;
      if (_dist(sr ~/ n, sg ~/ n, sb ~/ n, br, bg, bb) > _pocketMeanTolerance) {
        continue;
      }
      for (final i in pocket) {
        isBg[i] = 1;
      }
    }
  }

  @visibleForTesting
  static Uint8List flattenOnWhiteSync(Uint8List bytes) {
    final decoded = _decode(bytes);
    if (decoded == null || decoded.numChannels < 4) return bytes;
    var hasAlpha = false;
    for (final p in decoded) {
      if (p.a < 250) {
        hasAlpha = true;
        break;
      }
    }
    if (!hasAlpha) return bytes;
    final out = img.Image(width: decoded.width, height: decoded.height);
    img.fill(out, color: img.ColorRgb8(255, 255, 255));
    img.compositeImage(out, decoded);
    return Uint8List.fromList(img.encodePng(out));
  }
}
