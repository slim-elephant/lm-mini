import 'dart:io';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/native_model_guard.dart';

List<int> _varint(int value) {
  final out = <int>[];
  var v = value;
  while (v >= 0x80) {
    out.add((v & 0x7F) | 0x80);
    v >>= 7;
  }
  out.add(v);
  return out;
}

/// A small but well-formed ONNX ModelProto: ir_version, producer_name, a
/// graph of [graphBytes] bytes and one opset_import.
Uint8List _onnx({int graphBytes = 4000}) => Uint8List.fromList([
      0x08, 0x09, // field 1 varint: ir_version 9
      0x12, 0x04, ...'test'.codeUnits, // field 2: producer_name
      0x3A, ..._varint(graphBytes), ...List.filled(graphBytes, 0x0A), // graph
      0x42, 0x02, 0x10, 0x11, // field 8: opset_import
    ]);

void main() {
  late Directory tmp;
  setUp(() => tmp = Directory.systemTemp.createTempSync('guard'));
  tearDown(() => tmp.deleteSync(recursive: true));

  String write(String name, List<int> bytes) {
    final file = File('${tmp.path}/$name')..writeAsBytesSync(bytes);
    return file.path;
  }

  group('ONNX model', () {
    test('a whole model passes', () {
      expect(onnxFileProblem(write('ok.onnx', _onnx())), isNull);
    });

    test('a model cut short anywhere is caught', () {
      final whole = _onnx();
      for (final keep in [whole.length - 1, whole.length - 5, 3000, 1500]) {
        expect(onnxFileProblem(write('cut.onnx', whole.sublist(0, keep))),
            'cut short',
            reason: 'kept $keep of ${whole.length} bytes');
      }
    });

    test('missing, empty and tiny files are caught', () {
      expect(onnxFileProblem('${tmp.path}/nope.onnx'), 'missing');
      expect(onnxFileProblem(write('empty.onnx', [])), 'empty');
      expect(onnxFileProblem(write('tiny.onnx', [8, 9])), 'too small');
    });

    test('a file that is something else is caught', () {
      expect(onnxFileProblem(write('zeros.onnx', List.filled(5000, 0))),
          'not an ONNX model');
      expect(
          onnxFileProblem(write(
              'html.onnx',
              List.filled(300, '<html>error</html>'.codeUnits)
                  .expand((e) => e)
                  .toList())),
          isNotNull);
      // Well-formed protobuf without a graph is not a model either.
      expect(
          onnxFileProblem(write('nograph.onnx',
              [0x08, 0x09, 0x12, ..._varint(2000), ...List.filled(2000, 65)])),
          'not an ONNX model');
    });
  });

  group('GGUF model', () {
    test('magic and size are checked', () {
      final good = [...'GGUF'.codeUnits, 3, 0, 0, 0, ...List.filled(2000, 1)];
      expect(ggufFileProblem(write('ok.gguf', good), minBytes: 1024), isNull);
      expect(ggufFileProblem(write('small.gguf', good)), 'too small');
      expect(
          ggufFileProblem(write('html.gguf', List.filled(4000, 60)),
              minBytes: 1024),
          'not a GGUF model');
      expect(ggufFileProblem('${tmp.path}/nope.gguf'), 'missing');
    });
  });

  group('voice pack files', () {
    test('voices.bin must hold whole voices', () {
      expect(
          kokoroVoicesProblem(write('v.bin', Uint8List(kKokoroVoiceBytes * 2))),
          isNull);
      expect(
          kokoroVoicesProblem(
              write('v.bin', Uint8List(kKokoroVoiceBytes * 2 - 4096))),
          'cut short');
      expect(kokoroVoicesProblem(write('v.bin', [])), 'empty');
      expect(kokoroVoicesProblem('${tmp.path}/nope.bin'), 'missing');
    });

    test('tokens and espeak data are checked', () {
      expect(tokensFileProblem(write('tokens.txt', [])), 'empty');
      expect(
          tokensFileProblem(
              write('tokens.txt', 'a 1\nb 2\nc 3\nd 4\ne 5\n'.codeUnits)),
          isNull);

      final espeak = Directory('${tmp.path}/espeak-ng-data')..createSync();
      expect(espeakDataProblem(espeak.path), 'espeak-ng-data/phontab');
      for (final name in kEspeakCoreFiles) {
        File('${espeak.path}/$name').writeAsBytesSync([1, 2, 3]);
      }
      expect(espeakDataProblem(espeak.path), isNull);
      File('${espeak.path}/phondata').writeAsBytesSync([]);
      expect(espeakDataProblem(espeak.path), 'espeak-ng-data/phondata');
      expect(espeakDataProblem('${tmp.path}/none'), 'espeak-ng-data');
    });
  });

  test('speech engines load one at a time, in the order asked', () async {
    final log = <String>[];
    Future<int> load(String name, int ms) => SpeechEngineGate.run(() async {
          log.add('$name start');
          await Future<void>.delayed(Duration(milliseconds: ms));
          log.add('$name end');
          return ms;
        });
    final results = await Future.wait([
      load('voice', 30),
      load('recogniser', 5),
      SpeechEngineGate.run<int>(() async => throw StateError('boom'))
          .catchError((_) => -1),
      load('voice again', 1),
    ]);
    expect(results, [30, 5, -1, 1]);
    expect(log, [
      'voice start',
      'voice end',
      'recogniser start',
      'recogniser end',
      'voice again start',
      'voice again end',
    ]);
  });

  group('memory fit of a model with a vision file', () {
    const gb = 1000 * 1000 * 1000;
    OnDeviceMemoryFit fit(double ram, double model, double vision,
            {bool images = false}) =>
        onDeviceMemoryFit(
          ramGb: ram,
          modelBytes: (model * gb).round(),
          visionBytes: (vision * gb).round(),
          hasImages: images,
        );

    test('a small vision model fits a 4 GB phone, pictures included', () {
      // LFM 2.5 VL 1.6B: 0.73 GB model, 0.58 GB vision file.
      expect(fit(3.7, 0.73, 0.58, images: true), OnDeviceMemoryFit.fits);
    });

    test('text chat drops the vision file instead of being refused', () {
      // Ministral 3 3B on a 6 GB phone: model 2.1, vision 0.8, budget 2.5.
      expect(fit(5.6, 2.1, 0.8), OnDeviceMemoryFit.textOnly);
      expect(fit(5.6, 2.1, 0.8, images: true),
          OnDeviceMemoryFit.noRoomForPictures);
    });

    test('the same model reads pictures on an 8 GB phone', () {
      expect(fit(7.5, 2.1, 0.8, images: true), OnDeviceMemoryFit.fits);
    });

    test('a model too big on its own is refused either way', () {
      expect(fit(5.6, 2.7, 0.68), OnDeviceMemoryFit.tooBig);
      expect(fit(5.6, 2.7, 0, images: true), OnDeviceMemoryFit.tooBig);
    });

    test('unknown RAM refuses nothing', () {
      expect(fit(0, 9, 2, images: true), OnDeviceMemoryFit.fits);
    });
  });
}
