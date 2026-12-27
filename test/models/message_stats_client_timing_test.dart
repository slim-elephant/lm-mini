import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/models/message_stats.dart';

void main() {
  final start = DateTime(2026, 12, 19, 10, 0, 0);

  test('timing measured by the app becomes the stats the bubble shows', () {
    final stats = MessageStats.fromClientTiming(
      streamStart: start,
      firstToken: start.add(const Duration(milliseconds: 1500)),
      outputTokens: 120,
      end: start.add(const Duration(milliseconds: 9500)),
    )!;
    expect(stats.totalOutputTokens, 120);
    expect(stats.timeToFirstTokenSeconds, 1.5);
    expect(stats.generationTime, 8.0);
    expect(stats.tokensPerSecond, 15.0);
    expect(stats.formattedTTFT, '1500 ms');
    expect(stats.formattedTokensPerSecond, '15.0 t/s');
    // Same keys the server path stores, so it survives the database.
    final back = MessageStats.fromJson(stats.toJson());
    expect(back.totalOutputTokens, 120);
    expect(back.tokensPerSecond, 15.0);
    expect(back.timeToFirstTokenSeconds, 1.5);
  });

  test('no reply, no stats', () {
    expect(
      MessageStats.fromClientTiming(
          streamStart: start, firstToken: null, outputTokens: 0),
      isNull,
    );
    expect(
      MessageStats.fromClientTiming(
          streamStart: start, firstToken: start, outputTokens: 0),
      isNull,
    );
  });

  test('a reply that ends at once does not divide by zero', () {
    final stats = MessageStats.fromClientTiming(
      streamStart: start,
      firstToken: start,
      outputTokens: 1,
      end: start,
    )!;
    expect(stats.tokensPerSecond, 0.0);
  });
}
