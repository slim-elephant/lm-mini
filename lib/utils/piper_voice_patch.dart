import 'dart:io';
import 'dart:typed_data';

/// Switches the pronunciation rules of a Piper voice file.
///
/// A Piper `.onnx` names the espeak-ng voice that turns text into sounds in
/// its metadata (`voice` = `sk`). No Piper voice exists for Esperanto, so
/// LM Mini borrows one from a language with nearly the same sounds and
/// changes that entry to `eo`: the text is then read by Esperanto rules and
/// spoken by the borrowed voice.
///
/// The entry is rewritten in place. Both codes must have the same length so
/// no other byte of the file moves.
abstract final class PiperVoicePatch {
  /// The metadata entry `voice = <code>` as it is stored in the file.
  static Uint8List entryFor(String code) => Uint8List.fromList([
        0x0a, 0x05, ...'voice'.codeUnits, // key, length 5
        0x12, code.length, ...code.codeUnits, // value
      ]);

  /// Rewrites `voice = [from]` to `voice = [to]` in [onnx].
  ///
  /// Returns true when the file now names [to] (also when it already did).
  /// Returns false, and leaves the file untouched, when neither entry is
  /// found.
  static Future<bool> apply(
    File onnx, {
    required String from,
    required String to,
  }) async {
    if (from.length != to.length) {
      throw ArgumentError('voice codes must have the same length');
    }
    if (!onnx.existsSync()) return false;
    final oldEntry = entryFor(from);
    final newEntry = entryFor(to);
    final offsets = await _find(onnx, oldEntry);
    if (offsets.isEmpty) {
      return (await _find(onnx, newEntry)).isNotEmpty;
    }
    final raf = await onnx.open(mode: FileMode.append);
    try {
      for (final at in offsets) {
        await raf.setPosition(at);
        await raf.writeFrom(newEntry);
      }
    } finally {
      await raf.close();
    }
    return true;
  }

  /// Every offset of [needle] in [file], read in pieces so a 30 MB model is
  /// never held in memory at once.
  static Future<List<int>> _find(File file, Uint8List needle) async {
    const chunk = 1 << 20;
    final found = <int>[];
    final raf = await file.open();
    try {
      final length = await raf.length();
      var position = 0;
      var carry = Uint8List(0);
      while (position < length) {
        final data = await raf.read(chunk);
        if (data.isEmpty) break;
        final buffer = Uint8List(carry.length + data.length)
          ..setRange(0, carry.length, carry)
          ..setRange(carry.length, carry.length + data.length, data);
        final base = position - carry.length;
        final last = buffer.length - needle.length;
        for (var i = 0; i <= last; i++) {
          if (buffer[i] != needle[0]) continue;
          var match = true;
          for (var j = 1; j < needle.length; j++) {
            if (buffer[i + j] != needle[j]) {
              match = false;
              break;
            }
          }
          if (match) found.add(base + i);
        }
        // Keep the tail: an entry may straddle two pieces.
        final keep = buffer.length < needle.length - 1
            ? buffer.length
            : needle.length - 1;
        carry = Uint8List.sublistView(buffer, buffer.length - keep);
        position += data.length;
      }
    } finally {
      await raf.close();
    }
    return found;
  }
}
