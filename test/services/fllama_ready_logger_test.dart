import 'dart:async';
import 'dart:isolate';

import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/services/on_device_fllama_endpoint.dart';

void main() {
  test('the ready logger can be copied to fllama\'s helper isolate', () async {
    final ready = ReceivePort();
    final logger = fllamaModelReadyLogger(ready.sendPort);

    // fllama sends the request, logger included, through a SendPort. A
    // closure holding anything unsendable throws here, fllama swallows the
    // error and the chat waits on "Loading model" for ever.
    final probe = ReceivePort();
    expect(() => probe.sendPort.send(logger), returnsNormally);
    final copy = await probe.first as void Function(String);

    // For contrast: a closure over a stream controller is refused.
    final controller = StreamController<String>();
    void unsendable(String line) => controller.add(line);
    final probe2 = ReceivePort();
    expect(() => probe2.sendPort.send(unsendable), throwsArgumentError);
    probe2.close();
    unawaited(controller.close());

    // Both the original and the copy report the engine's ready line, and
    // nothing else.
    final got = <Object?>[];
    final sub = ready.listen(got.add);
    logger('[fllama] Inference start');
    logger('[fllama] token: "Hi"  cumulative(2 chars)');
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(got, isEmpty);
    logger('[fllama] Model ready (13363 ms)');
    copy('[fllama] Model ready (2 ms)');
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(got, hasLength(2));
    await sub.cancel();
    ready.close();
  });
}
