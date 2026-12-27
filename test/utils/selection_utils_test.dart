import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/utils/selection_utils.dart';

const _reply = '''
## 🏆 Anker 511 Nano 4 (30W USB-C) ⭐ Billigst!

- **Proshop.dk**: **159 kr.** (ekskl. moms = **127,20 kr. ex moms**)
- Denne er markant billigere end Apples officielle ladere!

## Andre gode alternativer:

**Anker 30W USB-C Nano Charger**:

- **Proshop.dk**: ~159-399 kr afhængigt af model/farve
- Den "hvide" version er typisk billigere end den sorte

See [the shop](https://example.com/anker) for more.
''';

void main() {
  test('a short selection copies only that text, not the reply before it', () {
    // The first "A" of the reply is in the first heading: the old matcher
    // started there and ran on to the selected line.
    final out = SelectionUtils.extractMarkdown(
        'Anker 30W USB-C Nano Charger', _reply);
    expect(out, '**Anker 30W USB-C Nano Charger**');
  });

  test('a selection inside a sentence stays that selection', () {
    expect(
      SelectionUtils.extractMarkdown('markant billigere', _reply),
      'markant billigere',
    );
  });

  test('a selection over several lines keeps its markdown', () {
    final out = SelectionUtils.extractMarkdown(
      '• Proshop.dk: ~159-399 kr afhængigt af model/farve\n'
      '• Den "hvide" version er typisk billigere end den sorte',
      _reply,
    );
    expect(
      out,
      '**Proshop.dk**: ~159-399 kr afhængigt af model/farve\n'
      '- Den "hvide" version er typisk billigere end den sorte',
    );
  });

  test('the second of two similar lines is not widened to the first', () {
    final out = SelectionUtils.extractMarkdown('afhængigt af model', _reply);
    expect(out, 'afhængigt af model');
  });

  test('text that cannot be found is copied as selected', () {
    // A link's address sits between the words in the source.
    expect(
      SelectionUtils.extractMarkdown('the shop for more', _reply),
      'the shop for more',
    );
    expect(SelectionUtils.extractMarkdown('not in reply', _reply),
        'not in reply');
    expect(SelectionUtils.extractMarkdown('', _reply), '');
  });
}
