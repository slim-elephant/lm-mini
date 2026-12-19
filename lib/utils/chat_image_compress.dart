import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:image/image.dart' as img;

import 'chat_image_payload.dart';
import 'vision_physical_batch.dart';

/// Shrinks chat vision attachments so LM Studio / llama.cpp is less likely
/// to kill the generation (OOM / `terminated`).
abstract final class ChatImageCompress {
  static const int maxEdge = 1280;
  static const int jpegQuality = 70;
  static const int aggressiveMaxEdge = 768;

  /// Longest edge for photos sent to LM Studio / llama.cpp.
  ///
  /// Gemma 4 encodes the image with non-causal attention, so the whole image
  /// must fit in one ubatch. LM Studio's default ubatch is 512. A square
  /// 768px image is about 300 tokens; a full-resolution photo goes past 512
  /// and llama-server aborts, which unloads the model.
  static const int llamaCppVisionMaxEdge = 768;
  static const int aggressiveJpegQuality = 50;
  static const failedUserMessage =
      "Couldn't shrink the attached image. Try a smaller photo.";

  /// Shrinks only photos whose pixel count would exceed llama.cpp's default
  /// physical batch. Returns null when every image is already safe.
  ///
  /// [maxEdge] caps the longest edge further, for a vision encoder that
  /// runs on a phone's CPU.
  static Future<List<String>?> shrinkUrlsToPhysicalBatch(
    List<String> urls, {
    int? maxEdge,
  }) async {
    if (urls.isEmpty) return null;
    final out = <String>[];
    var changed = false;
    for (final url in urls) {
      final shrunk = await shrinkUrlToPhysicalBatch(url, maxEdge: maxEdge);
      if (shrunk != null && shrunk != url) {
        out.add(shrunk);
        changed = true;
      } else {
        out.add(url);
      }
    }
    return changed ? out : null;
  }

  static Future<String?> shrinkUrlToPhysicalBatch(
    String url, {
    int? maxEdge,
  }) async {
    final bytes = await bytesFromUrl(url);
    if (bytes == null || bytes.isEmpty) return null;
    var result = await _offUiThread(
      () => _shrinkSync(bytes, maxEdge, jpegQuality),
    );
    if (result.unreadable) {
      // A format the Dart decoder doesn't know (HEIC): the engine's can.
      final rgba = await _decodeWithDartUi(bytes);
      if (rgba == null) return null;
      result = await _offUiThread(
        () => _shrinkRgbaSync(rgba, maxEdge, jpegQuality),
      );
    }
    final jpeg = result.jpeg;
    if (jpeg == null || jpeg.isEmpty) return null;
    return 'data:image/jpeg;base64,${base64Encode(jpeg)}';
  }

  /// Returns a new list when at least one URL got smaller; otherwise null.
  static Future<List<String>?> compressUrls(
    List<String> urls, {
    int edge = maxEdge,
    int quality = jpegQuality,
  }) async {
    if (urls.isEmpty) return null;
    final out = <String>[];
    var changed = false;
    for (final url in urls) {
      final compressed = await compressUrl(
        url,
        edge: edge,
        quality: quality,
      );
      if (compressed != null && compressed != url) {
        out.add(compressed);
        changed = true;
      } else {
        out.add(url);
      }
    }
    return changed ? out : null;
  }

  static Future<String?> compressUrl(
    String url, {
    int edge = maxEdge,
    int quality = jpegQuality,
  }) async {
    final bytes = await bytesFromUrl(url);
    if (bytes == null || bytes.isEmpty) return null;

    final jpeg = await compressBytes(
      bytes,
      edge: edge,
      quality: quality,
    );
    if (jpeg == null || jpeg.isEmpty) return null;
    if (jpeg.length >= bytes.length &&
        ChatImagePayload.decodedByteLength(url) <
            ChatImagePayload.largeDecodedBytes) {
      return null;
    }
    if (jpeg.length >= bytes.length) {
      // Still worth switching to JPEG of a resized frame when the original
      // was a huge PNG / HEIC even if encodeJpg couldn't beat the file size.
      final longest = await _offUiThread(() => _longestEdgeSync(bytes));
      if (longest != null && longest <= edge) return null;
    }
    return 'data:image/jpeg;base64,${base64Encode(jpeg)}';
  }

  /// The longest edge a [width]×[height] photo must be shrunk to before a
  /// local vision model gets it, or null when it is small enough already.
  static int? visionTargetEdge(int width, int height, {int? maxEdge}) {
    final longest = math.max(width, height);
    var edge = VisionPhysicalBatch.targetLongestEdge(width, height);
    if (maxEdge != null && maxEdge > 0 && maxEdge < edge) edge = maxEdge;
    return edge < longest ? edge : null;
  }

  static Future<Uint8List?> compressBytes(
    Uint8List bytes, {
    int edge = maxEdge,
    int quality = jpegQuality,
  }) async {
    final jpeg = await _offUiThread(() => _compressSync(bytes, edge, quality));
    if (jpeg != null) return jpeg;
    final rgba = await _decodeWithDartUi(bytes);
    if (rgba == null) return null;
    return _offUiThread(() => _encodeScaledSync(rgba.toImage(), edge, quality));
  }

  /// Decoding, resizing and encoding a photo in Dart takes seconds for a
  /// camera picture. On Android Dart shares the UI thread, so done there it
  /// froze the screen while a photo was being sent (Play reported "Input
  /// dispatching timed out" inside Dart code). It runs in its own isolate.
  ///
  /// Tests can set [debugRunInline] where isolates don't run (fake async).
  static Future<T> _offUiThread<T>(T Function() work) =>
      debugRunInline ? Future<T>.sync(work) : Isolate.run(work);

  /// For widget tests: do the work on the calling isolate.
  static bool debugRunInline = false;

  static Future<Uint8List?> bytesFromUrl(String url) async {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return null;
    if (trimmed.startsWith('data:')) {
      final comma = trimmed.indexOf(',');
      if (comma < 0 || comma + 1 >= trimmed.length) return null;
      try {
        return Uint8List.fromList(
          base64Decode(
              trimmed.substring(comma + 1).replaceAll(RegExp(r'\s'), '')),
        );
      } catch (_) {
        return null;
      }
    }
    if (trimmed.startsWith('http://') || trimmed.startsWith('https://')) {
      return null;
    }
    try {
      final file = File(trimmed);
      if (await file.exists()) return await file.readAsBytes();
    } catch (_) {}
    return null;
  }

  static Future<_Rgba?> _decodeWithDartUi(Uint8List bytes) async {
    try {
      final codec = await ui.instantiateImageCodec(bytes);
      final frame = await codec.getNextFrame();
      final image = frame.image;
      final w = image.width;
      final h = image.height;
      final bd = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
      image.dispose();
      if (bd == null) return null;
      return _Rgba(w, h, bd.buffer.asUint8List());
    } catch (_) {
      return null;
    }
  }
}

/// Raw pixels from the engine's decoder; plain data, so it can be handed to
/// another isolate.
class _Rgba {
  final int width;
  final int height;
  final Uint8List pixels;
  const _Rgba(this.width, this.height, this.pixels);

  img.Image toImage() => img.Image.fromBytes(
        width: width,
        height: height,
        bytes: pixels.buffer,
        numChannels: 4,
        order: img.ChannelOrder.rgba,
      );
}

class _Shrunk {
  /// The smaller JPEG, or null when nothing had to change (or could).
  final Uint8List? jpeg;

  /// The Dart decoder could not read the picture.
  final bool unreadable;
  const _Shrunk(this.jpeg, {this.unreadable = false});
}

img.Image? _decodeSync(Uint8List bytes) {
  try {
    return img.decodeImage(bytes);
  } catch (_) {
    return null;
  }
}

int? _longestEdgeSync(Uint8List bytes) {
  final decoded = _decodeSync(bytes);
  return decoded == null ? null : math.max(decoded.width, decoded.height);
}

Uint8List _encodeScaledSync(img.Image decoded, int edge, int quality) {
  final longest = math.max(decoded.width, decoded.height);
  var frame = decoded;
  if (longest > edge) {
    final scale = edge / longest;
    frame = img.copyResize(
      decoded,
      width: math.max(1, (decoded.width * scale).round()),
      height: math.max(1, (decoded.height * scale).round()),
      interpolation: img.Interpolation.linear,
    );
  }
  return Uint8List.fromList(img.encodeJpg(frame, quality: quality));
}

Uint8List? _compressSync(Uint8List bytes, int edge, int quality) {
  final decoded = _decodeSync(bytes);
  return decoded == null ? null : _encodeScaledSync(decoded, edge, quality);
}

_Shrunk _shrinkImageSync(img.Image decoded, int? maxEdge, int quality) {
  final edge = ChatImageCompress.visionTargetEdge(
    decoded.width,
    decoded.height,
    maxEdge: maxEdge,
  );
  if (edge == null) return const _Shrunk(null);
  return _Shrunk(_encodeScaledSync(decoded, edge, quality));
}

_Shrunk _shrinkSync(Uint8List bytes, int? maxEdge, int quality) {
  final decoded = _decodeSync(bytes);
  if (decoded == null) return const _Shrunk(null, unreadable: true);
  return _shrinkImageSync(decoded, maxEdge, quality);
}

_Shrunk _shrinkRgbaSync(_Rgba rgba, int? maxEdge, int quality) =>
    _shrinkImageSync(rgba.toImage(), maxEdge, quality);
