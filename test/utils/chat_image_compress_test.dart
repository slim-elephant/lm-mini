import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:lm_mini/utils/chat_image_compress.dart';
import 'package:lm_mini/utils/chat_image_payload.dart';

void main() {
  group('ChatImageCompress', () {
    test('shrinks a large JPEG under the vision payload cap', () async {
      final src = img.Image(width: 2400, height: 1800);
      final rnd = math.Random(1);
      for (var y = 0; y < src.height; y++) {
        for (var x = 0; x < src.width; x++) {
          src.setPixelRgb(
            x,
            y,
            rnd.nextInt(256),
            rnd.nextInt(256),
            rnd.nextInt(256),
          );
        }
      }
      final original = Uint8List.fromList(
        img.encodeJpg(src, quality: 95),
      );
      expect(original.length, greaterThan(ChatImagePayload.largeDecodedBytes));

      final compressed = await ChatImageCompress.compressBytes(original);
      expect(compressed, isNotNull);
      expect(compressed!.length, lessThan(original.length));

      final decoded = img.decodeImage(compressed)!;
      expect(decoded.width, lessThanOrEqualTo(ChatImageCompress.maxEdge));
      expect(decoded.height, lessThanOrEqualTo(ChatImageCompress.maxEdge));
    });

    test(
        'llama.cpp vision edge stays at 768 so Gemma 4 fits the default ubatch',
        () async {
      final src = img.Image(width: 1600, height: 1200);
      img.fill(src, color: img.ColorRgb8(40, 80, 120));
      final original = Uint8List.fromList(img.encodeJpg(src, quality: 90));
      final compressed = await ChatImageCompress.compressBytes(
        original,
        edge: ChatImageCompress.llamaCppVisionMaxEdge,
      );
      expect(compressed, isNotNull);
      final decoded = img.decodeImage(compressed!)!;
      expect(
        math.max(decoded.width, decoded.height),
        lessThanOrEqualTo(ChatImageCompress.llamaCppVisionMaxEdge),
      );
      expect(ChatImageCompress.llamaCppVisionMaxEdge, 768);
    });

    test('leaves a tiny thumbnail as-is', () async {
      final src = img.Image(width: 64, height: 48);
      img.fill(src, color: img.ColorRgb8(9, 9, 9));
      final original = Uint8List.fromList(img.encodeJpg(src, quality: 70));
      final dataUrl = 'data:image/jpeg;base64,${base64Encode(original)}';
      expect(ChatImagePayload.largeBytesOrNull([dataUrl]), isNull);
      expect(await ChatImageCompress.compressUrl(dataUrl), isNull);
    });
  });

  group('photo work stays off the UI thread', () {
    test('a camera-size photo is shrunk while the caller keeps running',
        () async {
      final src = img.Image(width: 3024, height: 4032);
      img.fill(src, color: img.ColorRgb8(40, 120, 200));
      final url = 'data:image/jpeg;base64,'
          '${base64Encode(img.encodeJpg(src, quality: 90))}';

      // A timer on this isolate. Decoding 12 megapixels in Dart takes
      // far longer than its period; had the work run here, it could not
      // have fired before the result arrived.
      var ticks = 0;
      final timer = Stream<void>.periodic(const Duration(milliseconds: 5))
          .listen((_) => ticks++);
      final shrunk = await ChatImageCompress.shrinkUrlToPhysicalBatch(
        url,
        maxEdge: 448,
      );
      await timer.cancel();

      expect(ticks, greaterThan(3), reason: 'the calling isolate was blocked');
      final out = img.decodeImage(base64Decode(shrunk!.split(',').last))!;
      expect(math.max(out.width, out.height), 448);
      expect(out.width, 336);
    });

    test('bytes that are not a picture come back as null, not an error',
        () async {
      final junk = Uint8List.fromList(List<int>.generate(4096, (i) => i % 7));
      expect(await ChatImageCompress.compressBytes(junk), isNull);
      expect(
        await ChatImageCompress.shrinkUrlToPhysicalBatch(
            'data:image/jpeg;base64,${base64Encode(junk)}'),
        isNull,
      );
    });
  });
}
