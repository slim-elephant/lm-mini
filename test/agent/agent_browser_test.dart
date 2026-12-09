import 'package:flutter_test/flutter_test.dart';
import 'package:lm_mini/agent/agent_browser.dart';
import 'package:lm_mini/agent/agent_browser_script.dart';
import 'package:lm_mini/agent/agent_task.dart';

void main() {
  group('what the browser may open', () {
    test('a full address is kept, a bare one gets https', () {
      expect(agentBrowserUri('https://www.booking.com/search?x=1').toString(),
          'https://www.booking.com/search?x=1');
      expect(agentBrowserUri('booking.com').toString(), 'https://booking.com');
      expect(agentBrowserUri(' "example.com/a b" '), isNotNull);
      expect(agentBrowserUri('<https://example.com>').toString(),
          'https://example.com');
      expect(agentBrowserUri('example.com:8080/x').toString(),
          'https://example.com:8080/x');
    });

    test('plain words become a web search', () {
      final uri = agentBrowserUri('cheap flights to Tokyo')!;
      expect(uri.host, 'duckduckgo.com');
      expect(uri.queryParameters['q'], 'cheap flights to Tokyo');
    });

    test('other schemes are refused', () {
      expect(agentBrowserUri('file:///etc/passwd'), isNull);
      expect(agentBrowserUri('javascript:alert(1)'), isNull);
      expect(agentBrowserUri('tel:+123456'), isNull);
      expect(agentBrowserUri('ftp://example.com/x'), isNull);
      expect(agentBrowserUri(''), isNull);
    });

    test('the user\'s own machine and network are refused', () {
      for (final address in [
        'http://localhost:1234/v1/models',
        'http://127.0.0.1:8188',
        'http://192.168.1.1/',
        'http://10.0.0.5/admin',
        'http://172.20.3.4/',
        'http://169.254.169.254/latest/meta-data',
        'http://100.100.1.1/',
        'http://[::1]:8080/',
        'http://[fd00::1]/',
        'http://printer.local/',
        'http://router/',
        'http://nas.lan/',
      ]) {
        expect(agentBrowserUri(address), isNull, reason: address);
        expect(agentBrowserAllows(Uri.parse(address)), isFalse,
            reason: address);
      }
      expect(agentBrowserAllows(Uri.parse('https://172.32.0.1/')), isTrue);
      expect(agentBrowserAllows(Uri.parse('https://8.8.8.8/')), isTrue);
      expect(agentBrowserAllows(Uri.parse('intent://scan/#Intent;end')),
          isFalse);
      expect(agentBrowserAllows(Uri.parse('about:blank')), isTrue);
    });

    test('the site shown drops www', () {
      expect(agentBrowserSite('https://www.airbnb.com/s/Tokyo'), 'airbnb.com');
      expect(agentBrowserSite('https://m.booking.com/'), 'm.booking.com');
    });
  });

  group('talking to the page', () {
    test('a script result is read on iOS and on Android', () {
      const json = '{"title":"Hi","more":false}';
      expect(decodeAgentBrowserResult(json), {'title': 'Hi', 'more': false});
      // Android encodes the string once more.
      expect(decodeAgentBrowserResult('"{\\"title\\":\\"Hi\\",\\"more\\":false}"'),
          {'title': 'Hi', 'more': false});
      expect(decodeAgentBrowserResult('not json'), isNull);
      expect(decodeAgentBrowserResult(null), isNull);
      expect(decodeAgentBrowserResult('"just text"'), isNull);
    });

    test('an element number is read however the model writes it', () {
      expect(agentBrowserElementId(12), 12);
      expect(agentBrowserElementId('12'), 12);
      expect(agentBrowserElementId('[12]'), 12);
      expect(agentBrowserElementId(7.0), 7);
      expect(agentBrowserElementId('search box'), isNull);
      expect(agentBrowserElementId(0), isNull);
      expect(agentBrowserElementId(null), isNull);
    });

    test('the page is described with where it is and what is left', () {
      final top = formatAgentBrowserSnapshot({
        'title': 'Hotels in Kyoto',
        'url': 'https://example.com/kyoto',
        'text': '# Hotels\n[1] link "Ryokan A"\nfrom 120 USD',
        'y': 0,
        'h': 3000,
        'vh': 720,
        'more': false,
      });
      expect(top, startsWith('Page: Hotels in Kyoto\nURL: https://example.com/kyoto\n'));
      expect(top, contains('[1] link "Ryokan A"'));
      expect(top, isNot(contains('down the page')));
      expect(top, contains('browser_scroll'));

      final end = formatAgentBrowserSnapshot({
        'title': '',
        'url': 'https://example.com/kyoto',
        'text': '',
        'y': 2280,
        'h': 3000,
        'vh': 720,
        'more': false,
      }, note: 'The page did not scroll: this is all of it.');
      expect(end, startsWith('The page did not scroll'));
      expect(end, contains('Page: (no title)'));
      expect(end, contains('You are 76% down the page.'));
      expect(end, contains('(The page shows no text.)'));
      expect(end, isNot(contains('More of the page')));
    });

    test('typed text cannot break out of its script', () {
      final script =
          agentBrowserTypeScript(3, 'a"; alert(1); //\n</script>', submit: true);
      expect(script, contains(r'"a\"; alert(1); //\n</script>"'));
      expect(script, contains('(window.__lmm || [])[3]'));
    });
  });

  group('steps kept with the answer', () {
    test('saved tool calls are read back as steps', () {
      final open = AgentBrowserStep.fromToolCallMessage(
          'Tool call: browser_open({"url":"booking.com"})')!;
      expect(open.kind, AgentBrowserStepKind.open);
      expect(open.detail, 'https://booking.com');

      final type = AgentBrowserStep.fromToolCallMessage(
          'Tool call: browser_type({"id":4,"text":"Tokyo (NRT)","submit":true})')!;
      expect(type.kind, AgentBrowserStepKind.type);
      expect(type.detail, 'Tokyo (NRT)');

      expect(
          AgentBrowserStep.fromToolCallMessage(
                  'Tool call: browser_click({"id":12})')!
              .kind,
          AgentBrowserStepKind.click);
      expect(
          AgentBrowserStep.fromToolCallMessage(
                  'Tool call: browser_scroll({"direction":"down"})')!
              .detail,
          'down');
      expect(
          AgentBrowserStep.fromToolCallMessage(
              'Tool call: web_search({"query":"x"})'),
          isNull);
      expect(AgentBrowserStep.fromToolCallMessage('Tool call: browser_open(oops)'),
          isNull);
    });

    test('the status line names the site or the search', () {
      expect(agentBrowserStatus('browser_open', {'url': 'https://www.agoda.com/x'}),
          '🌐 Opening agoda.com…');
      expect(agentBrowserStatus('browser_open', {'url': 'flights to Tokyo'}),
          '🌐 Opening "flights to Tokyo"…');
      expect(agentBrowserStatus('browser_click', {'id': 3}),
          '🌐 Clicking on the page…');
    });
  });

  group('fitting pages in the context', () {
    test('page text is sized to the model', () {
      expect(agentBrowserSnapshotChars(4096), 2294);
      expect(agentBrowserSnapshotChars(8192), 4588);
      expect(agentBrowserSnapshotChars(32768), 7000);
      expect(agentBrowserSnapshotChars(1024), 1800);
      expect(agentBrowserSnapshotChars(0), 4000);
    });

    test('only the newest view of a page is kept whole', () {
      String page(String title) => formatAgentBrowserSnapshot({
            'title': title,
            'url': 'https://example.com/$title',
            'text': 'x' * 3000,
            'y': 0,
            'h': 720,
            'vh': 720,
            'more': false,
          });
      final messages = <Map<String, dynamic>>[
        {'role': 'user', 'content': 'go'},
        {'role': 'tool', 'content': page('one')},
        {'role': 'tool', 'content': 'Plan saved. 2 step(s) left.'},
        {'role': 'tool', 'content': page('two')},
        {'role': 'tool', 'content': 'Error: [4] is gone. This is the page now:\n${page('three')}'},
      ];
      trimAgentToolResults(messages);
      expect((messages[4]['content'] as String).length, greaterThan(3000));
      for (final i in [1, 3]) {
        final text = messages[i]['content'] as String;
        expect(text.length, lessThan(340));
        expect(text, startsWith('Page: '));
        expect(text, contains('URL: https://example.com/'));
        expect(text, contains('older view of this page'));
      }
      expect(messages[2]['content'], 'Plan saved. 2 step(s) left.');
    });
  });

  group('helping a model that is stuck', () {
    test('a wrong field is answered with the right ones', () {
      expect(
        agentBrowserFieldHint(
            '# Search\n[3] button "Start your search"\n[7] input "Where to?"\n'
            '[9] select "Guests" value="2" options: 1 | 2'),
        'The text fields on this page are: [7] input "Where to?"; '
        '[9] select "Guests" value="2" options: 1 | 2.',
      );
      expect(agentBrowserFieldHint('[3] button "Start your search"'),
          contains('No text field is showing'));
    });

    test('the same call is recognised whatever its options', () {
      expect(
        agentBrowserCallSignature(
            'browser_type', {'id': 10, 'text': 'Lisbon ', 'submit': true}),
        agentBrowserCallSignature(
            'browser_type', {'id': '[10]', 'text': 'lisbon', 'submit': false}),
      );
      expect(
        agentBrowserCallSignature('browser_click', {'id': 10}),
        isNot(agentBrowserCallSignature('browser_click', {'id': 11})),
      );
    });
  });
}
