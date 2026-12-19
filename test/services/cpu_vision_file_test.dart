import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/services/local_model_catalog.dart';
import 'package:lm_mini/services/local_model_download_service.dart';
import 'package:lm_mini/utils/chat_image_compress.dart';

void main() {
  tearDown(() => LocalModelDownloadService.debugCpuOnlyEngine = null);

  const ministral = 'mistralai/ministral-3-3b-instruct-2512/Q4_K_M';
  const lfmVl = 'liquidai/lfm2.5-vl-1.6b/Q4_K_M';

  test('every CPU vision file belongs to a vision model of the catalog', () {
    for (final entry in LocalModelCatalog.cpuVisionFiles.entries) {
      final spec = LocalModelCatalog.byId(entry.key);
      expect(spec, isNotNull, reason: entry.key);
      expect(spec!.supportsVision, isTrue, reason: entry.key);
      expect(spec.mmprojHfFile, isNotNull, reason: entry.key);
      // The point of the entry: not the BF16 file the model ships with.
      expect(entry.value.file.toLowerCase().contains('bf16'), isFalse,
          reason: entry.key);
      expect(entry.value.file, isNot(spec.mmprojHfFile), reason: entry.key);
      expect(entry.value.maxImageEdge, inInclusiveRange(224, 768));
    }
  });

  test('no vision model is left with a BF16 file on a CPU-only phone', () {
    LocalModelDownloadService.debugCpuOnlyEngine = true;
    for (final spec in LocalModelCatalog.entries) {
      final vision = LocalModelDownloadService.visionFileFor(spec);
      if (vision == null) continue;
      expect(vision.file.toLowerCase().contains('bf16'), isFalse,
          reason: '${spec.id} would read photos with ${vision.file}');
    }
  });

  test('a CPU-only phone gets the CPU file, an Apple device the published one',
      () {
    final spec = LocalModelCatalog.byId(ministral)!;

    LocalModelDownloadService.debugCpuOnlyEngine = true;
    final cpu = LocalModelDownloadService.visionFileFor(spec)!;
    expect(cpu.repo, 'ggml-org/Ministral-3-3B-Instruct-2512-GGUF');
    expect(cpu.file, 'mmproj-Ministral-3-3B-Instruct-2512-Q8_0.gguf');
    expect(LocalModelDownloadService.visionMaxImageEdgeFor(spec), 448);

    LocalModelDownloadService.debugCpuOnlyEngine = false;
    final gpu = LocalModelDownloadService.visionFileFor(spec)!;
    expect(gpu.repo, spec.hfRepo);
    expect(gpu.file, spec.mmprojHfFile);
    expect(LocalModelDownloadService.visionMaxImageEdgeFor(spec), isNull);
  });

  test('a model with a fast vision file is left alone everywhere', () {
    final spec = LocalModelCatalog.byId(lfmVl)!;
    for (final cpuOnly in [true, false]) {
      LocalModelDownloadService.debugCpuOnlyEngine = cpuOnly;
      final vision = LocalModelDownloadService.visionFileFor(spec)!;
      expect(vision.repo, spec.hfRepo);
      expect(vision.file, spec.mmprojHfFile);
      expect(LocalModelDownloadService.visionMaxImageEdgeFor(spec), isNull);
    }
  });

  test('a text-only model has no vision file', () {
    LocalModelDownloadService.debugCpuOnlyEngine = true;
    final spec = LocalModelCatalog.byId('qwen/qwen3.5-2b/Q4_K_M')!;
    expect(LocalModelDownloadService.visionFileFor(spec), isNull);
  });

  group('photo size for a local vision model', () {
    test('a camera photo is shrunk to the usual limit', () {
      final edge = ChatImageCompress.visionTargetEdge(3024, 4032);
      expect(edge, isNotNull);
      expect(edge!, lessThanOrEqualTo(1024));
      expect(edge, greaterThan(448));
    });

    test('a CPU-only encoder gets it smaller still', () {
      expect(ChatImageCompress.visionTargetEdge(3024, 4032, maxEdge: 448),
          448);
      // A photo already within the usual limit is cut down too.
      expect(ChatImageCompress.visionTargetEdge(537, 768, maxEdge: 448), 448);
    });

    test('a photo that is small enough is not touched', () {
      expect(ChatImageCompress.visionTargetEdge(313, 448, maxEdge: 448),
          isNull);
      expect(ChatImageCompress.visionTargetEdge(400, 300), isNull);
    });
  });
}
