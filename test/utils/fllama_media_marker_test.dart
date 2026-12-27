import 'dart:ffi';
import 'dart:io';

import 'package:ffi/ffi.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/fllama_media_marker.dart';
import 'package:lm_mini/utils/streaming_phase.dart';

String? _getenv(String name) {
  final getenv = DynamicLibrary.process().lookupFunction<
      Pointer<Utf8> Function(Pointer<Utf8>),
      Pointer<Utf8> Function(Pointer<Utf8>)>('getenv');
  final n = name.toNativeUtf8();
  try {
    final v = getenv(n);
    return v == nullptr ? null : v.toDartString();
  } finally {
    malloc.free(n);
  }
}

void main() {
  test('pinning sets the placeholder llama.cpp reads, in this process', () {
    // The test host is macOS or Linux; both have setenv like the phones.
    expect(Platform.isMacOS || Platform.isLinux, isTrue);
    expect(pinFllamaMediaMarker(), isTrue);
    // Read back through libc, the way llama.cpp's getenv will.
    expect(_getenv(kFllamaMediaMarkerEnv), kFllamaMediaMarker);
    expect(_getenv(kFllamaMediaMarkerEnv), '<__media__>');
    // A second call is the cached answer.
    expect(pinFllamaMediaMarker(), isTrue);
  });

  test('a typed placeholder can no longer count as a picture', () {
    const typed = 'what does <__media__> mean? <__media__>';
    final safe = neutralizeMediaMarkers(typed);
    expect(safe.contains(kFllamaMediaMarker), isFalse);
    expect(safe, 'what does <__media__ > mean? <__media__ >');
    // Text without it, and picture tags, are left alone.
    const tag = '<img src="data:image/jpeg;base64,AAAA">\n\nhi';
    expect(neutralizeMediaMarkers(tag), same(tag));
  });

  group('engine errors are explained', () {
    test('the tokenize failure Google Play saw, with a picture', () {
      final text = describeFllamaError(
        'Failed to format input: Failed to tokenize prompt',
        hadImages: true,
      );
      expect(text, contains('could not read the picture'));
      expect(text, isNot(contains('tokenize')));
    });

    test('the same failure without a picture does not blame one', () {
      final text = describeFllamaError(
        'Failed to format input: Failed to tokenize prompt',
        hadImages: false,
      );
      expect(text, isNot(contains('picture')));
    });

    test('a photo the engine cannot open', () {
      expect(
        describeFllamaError('Failed to load image or audio file',
            hadImages: true),
        contains('could not be opened'),
      );
    });

    test('a model that did not load', () {
      expect(
        describeFllamaError('Error: Failed to create inference context',
            hadImages: false),
        contains('could not be loaded'),
      );
    });

    test('anything else keeps the engine text, short and on one line', () {
      final long = 'Error: ${'x' * 400}\nsecond line';
      final text = describeFllamaError(long, hadImages: false);
      expect(text, startsWith('The on-device model stopped with an error: x'));
      expect(text.contains('\n'), isFalse);
      expect(text.length, lessThan(260));
    });

    test('garbage from a freed native buffer is not shown to the user', () {
      // Both seen in support tickets (iOS, Gemma GGUF, 1.11.0).
      for (final raw in ['O', 'DXa', '\u0001\u0002p', 'p\u007f@8', 'Error: Q']) {
        final text = describeFllamaError(raw, hadImages: false);
        expect(text, kOnDeviceStoppedUnexpectedly, reason: raw);
        expect(isReadableEngineError(raw), isFalse, reason: raw);
      }
    });

    test('garbage with a prompt near the context limit names the cause', () {
      final text = describeFllamaError(
        'DXa',
        hadImages: false,
        promptNearContextLimit: true,
      );
      expect(text, contains('no longer fits'));
    });

    test('readable engine text is still passed on', () {
      expect(isReadableEngineError('Error: Unknown exception'), isTrue);
      expect(isReadableEngineError('{"code":500,"type":"server_error"}'),
          isTrue);
      expect(
        describeFllamaError('Error: Unknown exception', hadImages: false),
        'The on-device model stopped with an error: Unknown exception',
      );
      // Readable text wins over the size guess.
      expect(
        describeFllamaError('Error: Unknown exception',
            hadImages: false, promptNearContextLimit: true),
        contains('Unknown exception'),
      );
    });

    test('an empty finish that was not a stop is an error', () {
      expect(
        fllamaFinishedWithoutReply(
            response: '', responseJson: '', streamedAny: false, cancelled: false),
        isTrue,
      );
      // Stop pressed while loading: nothing to report.
      expect(
        fllamaFinishedWithoutReply(
            response: '', responseJson: '', streamedAny: false, cancelled: true),
        isFalse,
      );
      // A normal finish carries the final JSON.
      expect(
        fllamaFinishedWithoutReply(
            response: '', responseJson: '{"choices":[]}', streamedAny: false, cancelled: false),
        isFalse,
      );
      expect(
        fllamaFinishedWithoutReply(
            response: 'Hello', responseJson: '', streamedAny: true, cancelled: false),
        isFalse,
      );
    });

    test('prompt size guess against the context window', () {
      final small = [(role: 'user', content: 'hello there')];
      final big = [(role: 'user', content: 'word ' * 9000)];
      expect(fllamaPromptNearContextLimit(small, 8192), isFalse);
      expect(fllamaPromptNearContextLimit(big, 8192), isTrue);
    });

    test('the error object reads as its message', () {
      const e = OnDeviceEngineError('Plain words.', 'raw text');
      expect('$e', 'Plain words.');
      expect(e.raw, 'raw text');
    });
  });

  group('status lines for a photo message', () {
    test('reading the picture and fetching the vision file are stages', () {
      expect(StreamingPhase.canonical('Reading picture…'),
          StreamingPhase.readingPicture);
      expect(StreamingPhase.canonical('Downloading vision file…'),
          StreamingPhase.downloadingVisionFile);
      // "Downloading" must not be taken for "Loading model".
      expect(StreamingPhase.canonical('Downloading vision file…'),
          isNot(StreamingPhase.loadingModel));
    });

    test('they follow Loading model instead of replacing it', () {
      final log = <String>[];
      StreamingPhase.record(log, StreamingPhase.loadingModel);
      StreamingPhase.record(log, StreamingPhase.readingPicture);
      StreamingPhase.record(log, StreamingPhase.writing);
      expect(log, [
        StreamingPhase.loadingModel,
        StreamingPhase.readingPicture,
        StreamingPhase.writing,
      ]);
    });
  });
}
