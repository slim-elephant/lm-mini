import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/piper_voice_patch.dart';
import 'package:lm_mini/utils/tts_language_catalog.dart';

void main() {
  late Directory dir;
  setUp(() => dir = Directory.systemTemp.createTempSync('piper_patch'));
  tearDown(() => dir.deleteSync(recursive: true));

  /// A stand-in model: filler, then the metadata entries Piper writes.
  File model({required int fillerBytes, String voice = 'sk'}) {
    final b = BytesBuilder();
    b.add(Uint8List(fillerBytes)..fillRange(0, fillerBytes, 0x41));
    b.add([
      0x0a,
      0x08,
      ...'language'.codeUnits,
      0x12,
      0x06,
      ...'Slovak'.codeUnits
    ]);
    b.add(PiperVoicePatch.entryFor(voice));
    b.add([0x0a, 0x0a, ...'n_speakers'.codeUnits, 0x12, 0x01, 0x31]);
    return File('${dir.path}/voice.onnx')..writeAsBytesSync(b.takeBytes());
  }

  bool has(File f, String code) {
    final bytes = f.readAsBytesSync();
    final entry = PiperVoicePatch.entryFor(code);
    outer:
    for (var i = 0; i + entry.length <= bytes.length; i++) {
      for (var j = 0; j < entry.length; j++) {
        if (bytes[i + j] != entry[j]) continue outer;
      }
      return true;
    }
    return false;
  }

  test('switches the voice entry and changes nothing else', () async {
    final f = model(fillerBytes: 5000);
    final before = f.readAsBytesSync();
    expect(await PiperVoicePatch.apply(f, from: 'sk', to: 'eo'), isTrue);
    final after = f.readAsBytesSync();
    expect(after.length, before.length);
    expect(has(f, 'eo'), isTrue);
    expect(has(f, 'sk'), isFalse);
    var changed = 0;
    for (var i = 0; i < before.length; i++) {
      if (before[i] != after[i]) changed++;
    }
    expect(changed, 2);
  });

  test('finds an entry that straddles two read pieces', () async {
    // Pieces are 1 MiB: put the entry across that boundary.
    final f = model(fillerBytes: (1 << 20) - 20);
    expect(await PiperVoicePatch.apply(f, from: 'sk', to: 'eo'), isTrue);
    expect(has(f, 'eo'), isTrue);
  });

  test('a file already switched counts as done; a foreign file does not',
      () async {
    final done = model(fillerBytes: 100, voice: 'eo');
    expect(await PiperVoicePatch.apply(done, from: 'sk', to: 'eo'), isTrue);

    final other = model(fillerBytes: 100, voice: 'de');
    final before = other.readAsBytesSync();
    expect(await PiperVoicePatch.apply(other, from: 'sk', to: 'eo'), isFalse);
    expect(other.readAsBytesSync(), before);
  });

  test('the Esperanto pack is a borrowed voice read by Esperanto rules', () {
    final lang = TtsLanguageCatalog.byId('eo')!;
    final spec = TtsLanguageCatalog.assetById(lang.assetId)!;
    expect(spec.engine, TtsEngineKind.vits);
    expect(spec.espeakVoiceFrom, 'sk');
    expect(spec.espeakVoiceTo, 'eo');
    expect(spec.espeakVoiceMarker, 'espeak-voice-eo.ok');
    expect(TtsLanguageCatalog.testPhraseFor('eo'), contains('Saluton'));
    expect(TtsLanguageCatalog.speakersFor('eo').single['name'], 'Lili');
    // Voices used as published have no marker to wait for.
    expect(
      TtsLanguageCatalog.assetById(TtsLanguageCatalog.piperDeId)!
          .espeakVoiceMarker,
      isNull,
    );
  });
}
