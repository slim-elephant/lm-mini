import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:lm_mini/utils/reference_image.dart';

void main() {
  test('a large picture is scaled to the limit, keeping its shape', () {
    final big = Uint8List.fromList(
        img.encodeJpg(img.Image(width: 3000, height: 4000)));
    final out = img.decodeImage(downscaleReferenceSync(big))!;
    expect(out.height, kMaxReferenceSide);
    expect(out.width, 1152);

    final wide = Uint8List.fromList(
        img.encodePng(img.Image(width: 4000, height: 1000)));
    final w = img.decodeImage(downscaleReferenceSync(wide))!;
    expect((w.width, w.height), (kMaxReferenceSide, 384));
  });

  test('transparency survives, small and unreadable pictures are untouched',
      () {
    final cut = img.Image(width: 2000, height: 2000, numChannels: 4);
    final png = Uint8List.fromList(img.encodePng(cut));
    final out = img.decodeImage(downscaleReferenceSync(png))!;
    expect(out.hasAlpha, isTrue);
    expect(out.width, kMaxReferenceSide);
    expect(out.getPixel(5, 5).a, 0);

    final small =
        Uint8List.fromList(img.encodePng(img.Image(width: 768, height: 1024)));
    expect(identical(downscaleReferenceSync(small), small), isTrue);
    final junk = Uint8List.fromList([1, 2, 3]);
    expect(identical(downscaleReferenceSync(junk), junk), isTrue);
  });
}
