import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/models/chat_conversation.dart';
import 'package:lm_mini/models/system_prompt.dart';
import 'package:lm_mini/providers/chat_provider.dart';
import 'package:lm_mini/utils/outfit_tags.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  final now = DateTime(2026);
  SystemPrompt persona({String? worn}) => SystemPrompt(
        id: 'p',
        name: 'Kai',
        content: 'x',
        createdAt: now,
        updatedAt: now,
        expressionSprites: const {'neutral': 'n.png'},
        outfits: const [
          PersonaOutfit(
              id: 'o1', name: 'Sleepwear', sprites: {'neutral': 's.png'}),
          PersonaOutfit(id: 'o2', name: 'Armor', sprites: {'neutral': 'a.png'}),
        ],
        activeOutfitId: worn,
      );

  ChatProvider open() => ChatProvider()
    ..debugOpenConversation(ChatConversation(
      id: 'c1',
      title: 'Hunt',
      createdAt: now,
      updatedAt: now,
      messageIds: const [],
      settings: const {},
    ));

  Future<void> settle() => Future<void>.delayed(Duration.zero);

  test('a chat with no choice wears what the persona wears', () {
    final chat = open();
    expect(chat.chatOutfitIdFor('p'), isNull);
    expect(chat.dressedForChat(persona()).activeOutfit, isNull);
    expect(chat.dressedForChat(persona(worn: 'o2')).activeOutfit?.name, 'Armor');
  });

  test('the story changes into an outfit the persona has, for this chat',
      () async {
    final chat = open();
    chat.debugApplyOutfitRequest(persona(), const OutfitRequest('sleepwear'));
    await settle();
    expect(chat.chatOutfitIdFor('p'), 'o1');
    expect(chat.dressedForChat(persona()).activeSprites, {'neutral': 's.png'});
    final notice = chat.outfitNotice!;
    expect(notice['type'], 'changed');
    expect(notice['name'], 'Sleepwear');
    expect(notice['previous'], '');
    // The persona's own setting is untouched: other chats are unaffected.
    expect(persona().activeOutfitId, isNull);
  });

  test('"default" goes back, and overrides what the persona wears elsewhere',
      () async {
    final chat = open();
    chat.debugApplyOutfitRequest(
        persona(worn: 'o2'), const OutfitRequest('Default'));
    await settle();
    expect(chat.chatOutfitIdFor('p'), '');
    expect(chat.dressedForChat(persona(worn: 'o2')).activeOutfit, isNull);
    expect(chat.outfitNotice!['previous'], 'o2');
  });

  test('asking for what is already worn does nothing', () async {
    final chat = open();
    await chat.setChatOutfit('p', 'o1');
    chat.debugApplyOutfitRequest(persona(), const OutfitRequest('Sleepwear'));
    await settle();
    expect(chat.outfitNotice, isNull);
  });

  test('an unknown outfit is offered, not worn', () async {
    final chat = open();
    chat.debugApplyOutfitRequest(
        persona(), const OutfitRequest('Hunt', 'leather armour, bow'));
    await settle();
    expect(chat.chatOutfitIdFor('p'), isNull);
    final notice = chat.outfitNotice!;
    expect(notice['type'], 'wants');
    expect(notice['name'], 'Hunt');
    expect(notice['description'], 'leather armour, bow');
  });

  test('with story changes off, tags are ignored', () async {
    final chat = open();
    chat.debugApplyOutfitRequest(persona(), const OutfitRequest('Sleepwear'),
        mode: 'off');
    await settle();
    expect(chat.chatOutfitIdFor('p'), isNull);
    expect(chat.outfitNotice, isNull);
  });

  test('undo puts the previous outfit back and clears the chip', () async {
    final chat = open();
    await chat.setChatOutfit('p', 'o2');
    chat.debugApplyOutfitRequest(persona(), const OutfitRequest('Sleepwear'));
    await settle();
    final previous = chat.outfitNotice!['previous'] as String;
    expect(previous, 'o2');
    await chat.setChatOutfit('p', previous, clearNotice: true);
    expect(chat.chatOutfitIdFor('p'), 'o2');
    expect(chat.outfitNotice, isNull);
  });

  group('answers to "what are they wearing now"', () {
    test('a listed outfit is put on; the same one changes nothing', () async {
      final chat = open();
      chat.debugApplyOutfitAnswer(persona(), 'Armor | steel plate armour');
      await settle();
      expect(chat.chatOutfitIdFor('p'), 'o2');
      expect(chat.outfitNotice!['type'], 'changed');
      await chat.setOutfitNotice(null);
      chat.debugApplyOutfitAnswer(persona(), 'Armor');
      await settle();
      expect(chat.outfitNotice, isNull);
    });

    test('a new outfit is offered only when it was named as new', () async {
      final chat = open();
      // Off the list and not marked new: the model wandered; ignore it.
      chat.debugApplyOutfitAnswer(persona(), 'Swimsuit');
      await settle();
      expect(chat.outfitNotice, isNull);
      chat.debugApplyOutfitAnswer(
          persona(), 'NEW: Swimsuit | blue one-piece swimsuit');
      await settle();
      expect(chat.outfitNotice!['type'], 'wants');
      expect(chat.outfitNotice!['name'], 'Swimsuit');
      expect(chat.outfitNotice!['description'], 'blue one-piece swimsuit');
      expect(chat.chatOutfitIdFor('p'), isNull);
    });

    test('new outfits are ignored when none can be made', () async {
      final chat = open();
      chat.debugApplyOutfitAnswer(
          persona(), 'NEW: Swimsuit | blue one-piece swimsuit',
          mayCreate: false);
      await settle();
      expect(chat.outfitNotice, isNull);
    });
  });
}
