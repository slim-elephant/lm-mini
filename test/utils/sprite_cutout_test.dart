import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:lm_mini/utils/sprite_cutout.dart';

/// A 64×96 picture: [backdrop] with a dark-outlined figure that reaches the
/// bottom edge and has a patch of the backdrop colour inside it.
Uint8List _figure(img.Color backdrop, {bool gradient = false}) {
  final im = img.Image(width: 64, height: 96, numChannels: 4);
  for (var y = 0; y < 96; y++) {
    for (var x = 0; x < 64; x++) {
      final shade = gradient ? (y * 0.5).round() : 0;
      im.setPixelRgba(
        x,
        y,
        (backdrop.r - shade).clamp(0, 255).toInt(),
        (backdrop.g - shade).clamp(0, 255).toInt(),
        (backdrop.b - shade).clamp(0, 255).toInt(),
        255,
      );
    }
  }
  img.fillRect(im,
      x1: 20, y1: 30, x2: 44, y2: 95, color: img.ColorRgba8(30, 20, 40, 255));
  // "White shirt": backdrop colour, enclosed by the dark figure.
  img.fillRect(im,
      x1: 26, y1: 50, x2: 38, y2: 80, color: img.ColorRgba8(255, 255, 255, 255));
  return Uint8List.fromList(img.encodePng(im));
}

void main() {
  test('removes a plain backdrop and keeps the figure and its inside', () {
    final out = SpriteCutout.removePlainBackgroundSync(
        _figure(img.ColorRgba8(255, 255, 255, 255)));
    expect(out, isNotNull);
    final im = img.decodePng(out!)!;
    expect(im.getPixel(2, 2).a, 0); // corner backdrop gone
    expect(im.getPixel(60, 50).a, 0);
    expect(im.getPixel(32, 40).a, 255); // figure kept
    expect(im.getPixel(32, 65).a, 255); // enclosed white patch kept
  });

  test('follows a soft gradient backdrop', () {
    final out = SpriteCutout.removePlainBackgroundSync(
        _figure(img.ColorRgba8(240, 240, 245, 255), gradient: true));
    expect(out, isNotNull);
    final im = img.decodePng(out!)!;
    expect(im.getPixel(2, 2).a, 0);
    expect(im.getPixel(2, 90).a, 0); // darker end of the gradient
    expect(im.getPixel(32, 40).a, 255);
  });

  test('leaves a busy scene alone', () {
    final im = img.Image(width: 64, height: 64, numChannels: 4);
    for (var y = 0; y < 64; y++) {
      for (var x = 0; x < 64; x++) {
        im.setPixelRgba(x, y, (x * 37) % 256, (y * 53) % 256, (x * y) % 256, 255);
      }
    }
    expect(
      SpriteCutout.removePlainBackgroundSync(
          Uint8List.fromList(img.encodePng(im))),
      isNull,
    );
  });

  test('leaves an existing cut-out alone', () {
    final cut = SpriteCutout.removePlainBackgroundSync(
        _figure(img.ColorRgba8(255, 255, 255, 255)))!;
    expect(SpriteCutout.removePlainBackgroundSync(cut), isNull);
  });

  test('flattens a cut-out onto white for use as a reference', () {
    final cut = SpriteCutout.removePlainBackgroundSync(
        _figure(img.ColorRgba8(0, 200, 0, 255)))!;
    final flat = img.decodePng(SpriteCutout.flattenOnWhiteSync(cut))!;
    final corner = flat.getPixel(2, 2);
    expect([corner.r, corner.g, corner.b], [255, 255, 255]);
    final body = flat.getPixel(32, 40);
    expect([body.r, body.g, body.b], [30, 20, 40]);
    // An opaque picture comes back untouched.
    final opaque = _figure(img.ColorRgba8(255, 255, 255, 255));
    expect(SpriteCutout.flattenOnWhiteSync(opaque), same(opaque));
  });

  test('clears a small gap near the outline, keeps one deep inside', () {
    // 200×300 white backdrop, dark figure with two enclosed white gaps of
    // the same size: one just inside the outline (between hair strands),
    // one in the middle (the white of an eye).
    final im = img.Image(width: 200, height: 300, numChannels: 4);
    img.fill(im, color: img.ColorRgba8(255, 255, 255, 255));
    img.fillRect(im,
        x1: 40, y1: 40, x2: 160, y2: 299, color: img.ColorRgba8(60, 30, 50, 255));
    img.fillRect(im,
        x1: 44, y1: 100, x2: 50, y2: 110, color: img.ColorRgba8(255, 255, 255, 255));
    img.fillRect(im,
        x1: 97, y1: 100, x2: 103, y2: 110, color: img.ColorRgba8(255, 255, 255, 255));
    final out = img.decodePng(SpriteCutout.removePlainBackgroundSync(
        Uint8List.fromList(img.encodePng(im)))!)!;
    expect(out.getPixel(47, 105).a, 0, reason: 'gap by the outline is cleared');
    expect(out.getPixel(100, 105).a, 255, reason: 'gap deep inside is kept');
    expect(out.getPixel(100, 200).a, 255);
  });

  test('a backdrop too noisy to follow is left alone, not shredded', () {
    final im = img.Image(width: 160, height: 240, numChannels: 4);
    var seed = 7;
    int noise() {
      seed = (seed * 1103515245 + 12345) & 0x7fffffff;
      return seed % 120;
    }

    for (var y = 0; y < 240; y++) {
      for (var x = 0; x < 160; x++) {
        // Coarse blotches of grey over white, like a failed generation.
        final blotch = ((x ~/ 5) * 31 + (y ~/ 5) * 17) % 3 == 0 ? noise() : 0;
        im.setPixelRgba(x, y, 255 - blotch, 255 - blotch, 255 - blotch, 255);
      }
    }
    img.fillRect(im,
        x1: 50, y1: 60, x2: 110, y2: 239, color: img.ColorRgba8(60, 30, 50, 255));
    expect(
      SpriteCutout.removePlainBackgroundSync(
          Uint8List.fromList(img.encodePng(im))),
      isNull,
    );
  });

  test('a damaged file is left as it is', () {
    final junk = Uint8List.fromList([1, 2, 3]);
    expect(SpriteCutout.removePlainBackgroundSync(junk), isNull);
    expect(SpriteCutout.flattenOnWhiteSync(junk), same(junk));
  });

  group('a picture the model already cut out', () {
    test('is recognised by its see-through share', () {
      // An opaque picture with an alpha channel still needs cutting out.
      expect(
          SpriteCutout.isCutOutSync(_figure(img.ColorRgba8(255, 255, 255, 255))),
          isFalse);
      // The remover's own result is a cut-out.
      final cut = SpriteCutout.removePlainBackgroundSync(
          _figure(img.ColorRgba8(255, 255, 255, 255)))!;
      expect(SpriteCutout.isCutOutSync(cut), isTrue);
      // No alpha channel at all, and junk bytes.
      final rgb = img.Image(width: 8, height: 8);
      expect(
          SpriteCutout.isCutOutSync(Uint8List.fromList(img.encodePng(rgb))),
          isFalse);
      expect(SpriteCutout.isCutOutSync(Uint8List.fromList([1, 2, 3])), isFalse);
    });

    test('a stray see-through speck does not count', () {
      final im = img.Image(width: 100, height: 100, numChannels: 4);
      img.fill(im, color: img.ColorRgba8(200, 200, 200, 255));
      im.setPixelRgba(0, 0, 0, 0, 0, 0);
      expect(
          SpriteCutout.isCutOutSync(Uint8List.fromList(img.encodePng(im))),
          isFalse);
    });
  });
}
