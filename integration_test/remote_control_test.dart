// Drives the real app from command files, for recording tutorial videos in
// the iOS Simulator. Not a test of anything.
//
//   flutter run integration_test/remote_control_test.dart -d <simulator> \
//       --dart-define=RC_DIR=/path/on/the/mac
//
// Write "<id>|<command>" to RC_DIR/cmd.txt; the result lands in ack.txt.
import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:lm_mini/main.dart' as app;

const _dir = String.fromEnvironment('RC_DIR');

void main() {
  final binding = IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  binding.framePolicy = LiveTestWidgetsFlutterBindingFramePolicy.fullyLive;

  testWidgets('remote control', (tester) async {
    app.main();
    final cmdFile = File('$_dir/cmd.txt');
    final ackFile = File('$_dir/ack.txt');
    final logFile = File('$_dir/log.jsonl');
    var lastId = cmdFile.existsSync() ? cmdFile.readAsStringSync().split('|').first : '';
    void log(Map<String, Object?> entry) {
      logFile.writeAsStringSync(
        '${jsonEncode({'t': DateTime.now().millisecondsSinceEpoch, ...entry})}\n',
        mode: FileMode.append,
      );
    }

    Finder byText(String text) {
      final exact = find.text(text).hitTestable();
      if (exact.evaluate().isNotEmpty) return exact;
      final rich = find.textContaining(text, findRichText: true).hitTestable();
      if (rich.evaluate().isNotEmpty) return rich;
      final tip = find.byTooltip(text).hitTestable();
      if (tip.evaluate().isNotEmpty) return tip;
      return find.bySemanticsLabel(text).hitTestable();
    }

    while (true) {
      await tester.pump(const Duration(milliseconds: 40));
      String raw;
      try {
        raw = cmdFile.existsSync() ? cmdFile.readAsStringSync().trim() : '';
      } catch (_) {
        continue;
      }
      final bar = raw.indexOf('|');
      if (bar <= 0) continue;
      final id = raw.substring(0, bar);
      if (id == lastId) continue;
      lastId = id;
      final command = raw.substring(bar + 1);
      final space = command.indexOf(' ');
      final verb = space < 0 ? command : command.substring(0, space);
      final arg = space < 0 ? '' : command.substring(space + 1);
      var result = 'ok';
      try {
        switch (verb) {
          case 'quit':
            ackFile.writeAsStringSync('$id|bye');
            return;
          case 'tap':
            final parts = arg.split('##');
            final finder = byText(parts.first);
            final index = parts.length > 1 ? int.parse(parts[1]) : 0;
            final at = tester.getCenter(finder.at(index));
            log({'tap': parts.first, 'x': at.dx, 'y': at.dy});
            await tester.tapAt(at);
            result = 'tapped ${at.dx.round()},${at.dy.round()}';
          case 'tapxy':
            final xy = arg.split(' ').map(double.parse).toList();
            log({'tap': 'xy', 'x': xy[0], 'y': xy[1]});
            await tester.tapAt(Offset(xy[0], xy[1]));
          case 'type':
            final field = find.byType(EditableText).hitTestable();
            final parts = arg.split('##');
            final index = parts.length > 1 ? int.parse(parts[1]) : 0;
            final target = field.at(index);
            await tester.tapAt(tester.getCenter(target));
            await tester.pump(const Duration(milliseconds: 300));
            log({'type': parts.first});
            for (var i = 1; i <= parts.first.length; i++) {
              final state = tester.state<EditableTextState>(target);
              state.userUpdateTextEditingValue(
                TextEditingValue(
                  text: parts.first.substring(0, i),
                  selection: TextSelection.collapsed(offset: i),
                ),
                SelectionChangedCause.keyboard,
              );
              await tester.pump(const Duration(milliseconds: 45));
            }
          case 'unfocus':
            FocusManager.instance.primaryFocus?.unfocus();
          case 'typefile':
            // Text from a file on the Mac, so a secret never passes through
            // the command or the log.
            final parts = arg.split('##');
            final secret = File('$_dir/${parts.first}').readAsStringSync().trim();
            final field = find.byType(EditableText).hitTestable();
            final target = field.at(parts.length > 1 ? int.parse(parts[1]) : 0);
            await tester.tapAt(tester.getCenter(target));
            await tester.pump(const Duration(milliseconds: 300));
            log({'type': '(from file)'});
            for (var i = 2; i <= secret.length; i += 2) {
              tester.state<EditableTextState>(target).userUpdateTextEditingValue(
                TextEditingValue(
                  text: secret.substring(0, i),
                  selection: TextSelection.collapsed(offset: i),
                ),
                SelectionChangedCause.keyboard,
              );
              await tester.pump(const Duration(milliseconds: 30));
            }
            tester.state<EditableTextState>(target).userUpdateTextEditingValue(
              TextEditingValue(
                text: secret,
                selection: TextSelection.collapsed(offset: secret.length),
              ),
              SelectionChangedCause.keyboard,
            );
          case 'drag':
            final v = arg.split(' ').map(double.parse).toList();
            await tester.timedDragFrom(Offset(v[0], v[1]), Offset(v[2], v[3]),
                const Duration(milliseconds: 450));
          case 'shot':
            // The app's own picture of the screen, so a system alert of
            // the simulator can't cover it.
            final view = tester.binding.renderViews.first;
            // ignore: invalid_use_of_protected_member
            final layer = view.layer! as OffsetLayer;
            final image = await layer.toImage(
              // The root layer is in physical pixels.
              Offset.zero & tester.view.physicalSize,
              pixelRatio: 2 / tester.view.devicePixelRatio,
            );
            final data = await image.toByteData(format: ui.ImageByteFormat.png);
            File('$_dir/$arg').writeAsBytesSync(data!.buffer.asUint8List());
          case 'back':
            await tester.pageBack();
          case 'dump':
            final out = StringBuffer();
            final size = tester.view.physicalSize / tester.view.devicePixelRatio;
            out.writeln('screen ${size.width}x${size.height}');
            for (final element in find.byType(Text).hitTestable().evaluate()) {
              final widget = element.widget as Text;
              final text = widget.data ?? widget.textSpan?.toPlainText() ?? '';
              if (text.trim().isEmpty) continue;
              final box = element.renderObject as RenderBox;
              final at = box.localToGlobal(box.size.center(Offset.zero));
              out.writeln('${at.dx.round()},${at.dy.round()}  ${text.replaceAll('\n', ' ⏎ ')}');
            }
            for (final element in find.byType(EditableText).hitTestable().evaluate()) {
              final box = element.renderObject as RenderBox;
              final at = box.localToGlobal(box.size.center(Offset.zero));
              out.writeln('${at.dx.round()},${at.dy.round()}  [field] ${(element.widget as EditableText).controller.text}');
            }
            for (final element in find.byType(Tooltip).hitTestable().evaluate()) {
              final box = element.renderObject as RenderBox;
              final at = box.localToGlobal(box.size.center(Offset.zero));
              out.writeln('${at.dx.round()},${at.dy.round()}  [tooltip] ${(element.widget as Tooltip).message}');
            }
            File('$_dir/dump.txt').writeAsStringSync(out.toString());
          default:
            result = 'unknown verb $verb';
        }
      } catch (e) {
        result = 'error: ${e.toString().split('\n').first}';
      }
      ackFile.writeAsStringSync('$id|$result');
    }
  }, timeout: Timeout.none);
}
