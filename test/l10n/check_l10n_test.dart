import 'package:flutter_test/flutter_test.dart';

import '../../tool/check_l10n.dart' as gate;

void main() {
  group('missingKeyFailures', () {
    test('fails a new untranslated key that is not in the baseline', () {
      expect(
        gate.missingKeyFailures({
          'de': ['greeting'],
        }, const {}),
        ['de is missing "greeting"'],
      );
    });

    test('allows a key recorded in the baseline', () {
      expect(
        gate.missingKeyFailures(
          {
            'de': ['greeting'],
          },
          {
            'de': ['greeting'],
          },
        ),
        isEmpty,
      );
    });
  });

  group('englishValueFailures', () {
    test('flags a value identical to the English template', () {
      expect(
        gate.englishValueFailures(
          {'greeting': 'Hello'},
          {
            'de': {'greeting': 'Hello'},
          },
        ),
        ['de has "greeting" identical to English'],
      );
    });

    test('passes a translated value', () {
      expect(
        gate.englishValueFailures(
          {'greeting': 'Hello'},
          {
            'de': {'greeting': 'Hallo'},
          },
        ),
        isEmpty,
      );
    });

    test('allows a deliberate cognate on the allowlist', () {
      expect(
        gate.englishValueFailures(
          {'animateAddButton': 'Animation'},
          {
            'de': {'animateAddButton': 'Animation'},
          },
        ),
        isEmpty,
      );
    });

    test('still flags an allowlisted cognate in another locale', () {
      expect(
        gate.englishValueFailures(
          {'animateAddButton': 'Animation'},
          {
            'fr': {'animateAddButton': 'Animation'},
            'es': {'animateAddButton': 'Animation'},
          },
        ),
        ['es has "animateAddButton" identical to English'],
      );
    });
  });
}
