import 'dart:typed_data';

import 'package:image/image.dart' as img;

/// The longest side a reference picture is sent to an image backend with.
/// Larger pictures are scaled down first: image models work at about this
/// size anyway, and a full-size photo is slow to upload and can exceed a
/// provider's request limit.
const int kMaxReferenceSide = 1536;

/// [bytes] scaled so its longest side is at most [kMaxReferenceSide]. A
/// picture already small enough, or one that can't be read, comes back
/// unchanged. Pictures with transparency stay PNG; others become JPEG.
Uint8List downscaleReferenceSync(Uint8List bytes) =>
    downscaleReferenceTo(bytes, kMaxReferenceSide);

Uint8List downscaleReferenceTo(Uint8List bytes, int maxSide) {
  try {
    final image = img.decodeImage(bytes);
    if (image == null) return bytes;
    final longest = image.width > image.height ? image.width : image.height;
    if (longest <= maxSide) return bytes;
    final scaled = image.width >= image.height
        ? img.copyResize(image,
            width: maxSide, interpolation: img.Interpolation.average)
        : img.copyResize(image,
            height: maxSide, interpolation: img.Interpolation.average);
    return scaled.hasAlpha
        ? Uint8List.fromList(img.encodePng(scaled))
        : Uint8List.fromList(img.encodeJpg(scaled, quality: 92));
  } catch (_) {
    return bytes;
  }
}
