import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:lm_mini/models/system_prompt.dart';
import 'package:lm_mini/utils/chat_look.dart';

void main() {
  final now = DateTime(2026);
  SystemPrompt persona({String? worn, String? avatar, bool sprites = true}) =>
      SystemPrompt(
        id: 'p',
        name: 'Kai',
        content: 'x',
        createdAt: now,
        updatedAt: now,
        avatarPath: avatar,
        expressionSprites: sprites ? const {'neutral': 'n.png'} : null,
        outfits: const [
          PersonaOutfit(id: 'o1', name: 'Armor', sprites: {'neutral': 'a.png'}),
        ],
        activeOutfitId: worn,
      );

  test('the look is the neutral sprite of what is worn, else the avatar', () {
    expect(chatLookSource(persona()), 'n.png');
    expect(chatLookSource(persona(worn: 'o1')), 'a.png');
    expect(chatLookSource(persona(sprites: false, avatar: 'me.png')), 'me.png');
    expect(chatLookSource(persona(sprites: false)), isNull);
    // A different outfit is a different look.
    expect(chatLookKey(persona()), isNot(chatLookKey(persona(worn: 'o1'))));
    expect(chatLookKey(persona(sprites: false)), isNull);
  });

  test('sent at the start, not again while it is still recent', () {
    const look = 'data:image/jpeg;base64,AAAAlookpicture';
    const photo = 'data:image/jpeg;base64,BBBBuserphoto';
    final key = chatLookKey(persona())!;
    // Nothing sent yet.
    expect(
        chatNeedsLook(recentImageUrls: const [], lookSigs: null, lookKey: key),
        isTrue);
    final sigs = {chatLookSignature(look): key};
    // In the recent messages: no need.
    expect(
        chatNeedsLook(
            recentImageUrls: [
              [photo],
              null,
              [look]
            ],
            lookSigs: sigs,
            lookKey: key),
        isFalse);
    // Scrolled out of the recent window (a long chat): send again.
    expect(
        chatNeedsLook(
            recentImageUrls: [
              [photo],
              null
            ],
            lookSigs: sigs,
            lookKey: key),
        isTrue);
  });

  test('sent again when the outfit changes', () {
    const look = 'data:image/jpeg;base64,AAAAlookpicture';
    final sigs = {chatLookSignature(look): chatLookKey(persona())!};
    expect(
        chatNeedsLook(
            recentImageUrls: [
              [look]
            ],
            lookSigs: sigs,
            lookKey: chatLookKey(persona(worn: 'o1'))!),
        isTrue);
  });

  test('the user sees their own pictures, never the look', () {
    const look = 'data:image/jpeg;base64,AAAAlookpicture';
    const photo = 'data:image/jpeg;base64,BBBBuserphoto';
    final sigs = {chatLookSignature(look): 'k'};
    expect(visibleChatImages([photo, look], sigs), [photo]);
    expect(visibleChatImages([look], sigs), isEmpty);
    expect(visibleChatImages([photo, look], null), [photo, look]);
    expect(visibleChatImages(null, sigs), isEmpty);
  });

  test('the model is told once what the picture is', () {
    final once = applyChatLookNote('You are Kai.');
    expect(once, contains('how you look right now'));
    expect(applyChatLookNote(once), once);
  });

  test('the picture is flattened, shrunk and sent as JPEG', () {
    // A 1200×1800 cut-out: transparent with a dark figure.
    final im = img.Image(width: 1200, height: 1800, numChannels: 4);
    img.fillRect(im,
        x1: 400, y1: 400, x2: 800, y2: 1799, color: img.ColorRgba8(40, 30, 60, 255));
    final url =
        chatLookDataUrlFromBytes(Uint8List.fromList(img.encodePng(im)))!;
    expect(url, startsWith('data:image/jpeg;base64,'));
    final out = img.decodeJpg(base64Decode(url.split(',').last))!;
    expect(out.height, 768);
    expect(out.width, 512);
    // Transparent areas became white, not black.
    final corner = out.getPixel(5, 5);
    expect(corner.r, greaterThan(240));
    expect(chatLookDataUrlFromBytes(Uint8List.fromList([1, 2, 3])), isNull);
  });
}
