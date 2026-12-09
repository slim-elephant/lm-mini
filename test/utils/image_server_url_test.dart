import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/services/image_server_discovery_service.dart';
import 'package:lm_mini/utils/image_server_url.dart';

void main() {
  test('repairs a mistyped scheme', () {
    const want = 'http://192.168.100.107:7860';
    for (final typed in [
      'http//192.168.100.107:7860',
      'http:/192.168.100.107:7860',
      'http:192.168.100.107:7860',
      'http;//192.168.100.107:7860',
      'HTTP://192.168.100.107:7860/',
      ' http://192.168.100.107:7860// ',
      '192.168.100.107:7860',
    ]) {
      expect(normalizeImageServerUrl(typed), want, reason: typed);
    }
    expect(normalizeImageServerUrl('https//pod.example.com/'),
        'https://pod.example.com');
  });

  test('leaves good and unusual addresses alone', () {
    expect(normalizeImageServerUrl('http://studio.local:8188'),
        'http://studio.local:8188');
    expect(normalizeImageServerUrl('https://x.proxy.runpod.net/sd'),
        'https://x.proxy.runpod.net/sd');
    // A host that merely starts with "http" is not a broken scheme.
    expect(normalizeImageServerUrl('httpbox.local:7860'),
        'http://httpbox.local:7860');
    expect(normalizeImageServerUrl('   '), '');
  });

  group('classifyImageServer', () {
    test('ComfyUI by its system stats', () {
      final r = classifyImageServer(
          systemStatsStatus: 200,
          systemStatsBody: '{"system":{"comfyui_version":"0.41"},"devices":[]}',
          optionsStatus: null,
          optionsBody: null);
      expect(r?.provider, 'comfyui');
    });

    test('AUTOMATIC1111 by its options, also behind a login', () {
      expect(
          classifyImageServer(
                  systemStatsStatus: 404,
                  systemStatsBody: '{"detail":"Not Found"}',
                  optionsStatus: 200,
                  optionsBody: '{"sd_model_checkpoint":"m.safetensors"}')
              ?.provider,
          'a1111');
      final locked = classifyImageServer(
          systemStatsStatus: 404,
          systemStatsBody: '',
          optionsStatus: 401,
          optionsBody: '');
      expect(locked?.provider, 'a1111');
      expect(locked?.needsLogin, isTrue);
    });

    test('other web servers are not image servers', () {
      // A router page, an LLM server, a JSON API of something else.
      expect(
          classifyImageServer(
              systemStatsStatus: 200,
              systemStatsBody: '<html>router</html>',
              optionsStatus: 200,
              optionsBody: '<html>router</html>'),
          isNull);
      expect(
          classifyImageServer(
              systemStatsStatus: 404,
              systemStatsBody: '{"error":"x"}',
              optionsStatus: 404,
              optionsBody: '{"error":"x"}'),
          isNull);
      expect(
          classifyImageServer(
              systemStatsStatus: 200,
              systemStatsBody: '{"status":"ok"}',
              optionsStatus: 200,
              optionsBody: '{"models":[]}'),
          isNull);
      expect(
          classifyImageServer(
              systemStatsStatus: null,
              systemStatsBody: null,
              optionsStatus: null,
              optionsBody: null),
          isNull);
    });
  });
}
