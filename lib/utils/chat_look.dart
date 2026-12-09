/// Showing a vision model how its character looks.
///
/// The character's current picture is attached, unseen by the user, to the
/// first message of a chat and again to the first message after its outfit
/// changes. It then stays in the model's context like any other attached
/// picture, so it is sent once per look, not with every turn.
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

import '../models/system_prompt.dart';

/// Key in a conversation's settings: `{signature: lookKey}` for every look
/// picture attached in that chat.
const String kChatLookSigsKey = 'lookSigs';

const String _kChatLookMarker = '[LOOK_NOTE]';

/// How far back a look picture still counts as "in the model's context".
/// Older than this, long chats may have trimmed it away, so it is sent
/// again.
const int kChatLookWindow = 40;

/// Longest side of the picture sent to the model.
const int _kLookMaxSide = 768;

/// The picture that shows how [dressed] looks now (relative path): the
/// neutral sprite of what it wears, else its avatar. Null when it has no
/// picture.
String? chatLookSource(SystemPrompt dressed) =>
    dressed.activeSprites?['neutral'] ?? dressed.avatarPath;

/// Identifies one look: an outfit and the picture that shows it.
String? chatLookKey(SystemPrompt dressed) {
  final source = chatLookSource(dressed);
  return source == null ? null : '${dressed.activeOutfit?.id ?? ''}|$source';
}

/// A short fingerprint of an attached picture's URL, to recognise look
/// pictures later without storing the picture twice.
String chatLookSignature(String url) {
  final tail = url.length <= 32 ? url : url.substring(url.length - 32);
  return '${url.length}:$tail';
}

Map<String, String> _sigs(Object? raw) => raw is Map
    ? {
        for (final e in raw.entries)
          if (e.key is String && e.value is String)
            e.key as String: e.value as String,
      }
    : const {};

/// The attached pictures the user should see: everything except look
/// pictures, which were added for the model only.
List<String> visibleChatImages(List<String>? urls, Object? lookSigs) {
  if (urls == null || urls.isEmpty) return const [];
  final sigs = _sigs(lookSigs);
  if (sigs.isEmpty) return urls;
  return [
    for (final url in urls)
      if (!sigs.containsKey(chatLookSignature(url))) url,
  ];
}

/// Whether the look [lookKey] has to be sent: true unless one of the
/// [recentImageUrls] (the pictures of the last [kChatLookWindow] messages)
/// is a look picture for that same look.
bool chatNeedsLook({
  required Iterable<List<String>?> recentImageUrls,
  required Object? lookSigs,
  required String lookKey,
}) {
  final sigs = _sigs(lookSigs);
  if (sigs.isEmpty) return true;
  for (final urls in recentImageUrls) {
    for (final url in urls ?? const <String>[]) {
      if (sigs[chatLookSignature(url)] == lookKey) return false;
    }
  }
  return true;
}

/// What the model is told so it reads the picture as itself.
String applyChatLookNote(String systemPrompt) {
  if (systemPrompt.contains(_kChatLookMarker)) return systemPrompt;
  return '$systemPrompt\n\n$_kChatLookMarker A picture attached to a message '
      'that the user does not mention shows how you look right now. It is '
      'your own appearance, not something the user sent; do not describe or '
      'thank them for it.';
}

/// The picture at [path] as a `data:` URL a vision model accepts: over
/// white (a cut-out's transparency would read as black), at most
/// 768 pixels on its longest side, as JPEG. Null when it can't be read.
Future<String?> buildChatLookDataUrl(String path) async {
  try {
    final bytes = await File(path).readAsBytes();
    return compute(chatLookDataUrlFromBytes, bytes);
  } catch (e) {
    debugPrint('⚠️ look picture unreadable: $e');
    return null;
  }
}

@visibleForTesting
String? chatLookDataUrlFromBytes(Uint8List bytes) {
  final img.Image? decoded;
  try {
    decoded = img.decodeImage(bytes);
  } catch (_) {
    return null; // Not a picture, or a damaged one.
  }
  if (decoded == null) return null;
  var image = img.Image(width: decoded.width, height: decoded.height);
  img.fill(image, color: img.ColorRgb8(255, 255, 255));
  img.compositeImage(image, decoded);
  final longest = image.width > image.height ? image.width : image.height;
  if (longest > _kLookMaxSide) {
    image = image.width >= image.height
        ? img.copyResize(image,
            width: _kLookMaxSide, interpolation: img.Interpolation.average)
        : img.copyResize(image,
            height: _kLookMaxSide, interpolation: img.Interpolation.average);
  }
  return 'data:image/jpeg;base64,'
      '${base64Encode(img.encodeJpg(image, quality: 85))}';
}
