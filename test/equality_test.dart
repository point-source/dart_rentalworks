import 'dart:io';

import 'package:rentalworks/generated_code/home.swagger.dart';
import 'package:test/test.dart';

/// Offline tests for the generated `operator ==` overrides.
///
/// dart2js compiles a single `&&` chain across every field into nested `if`
/// blocks, one level per field. Large models then nest hundreds of levels deep
/// and overflow the stack of some JavaScript engines' background compilers.
/// `tool/flatten_equality.dart` rewrites the chains into one early-return
/// statement per field, which keeps the same value equality.
void main() {
  group('generated operator ==', () {
    test('uses one early-return statement per field', () {
      final offenders = <String>[];
      final files = Directory(
        'lib/generated_code',
      ).listSync().whereType<File>().where((f) => f.path.endsWith('.dart'));
      for (final file in files) {
        final source = file.readAsStringSync();
        final overrides = RegExp(r'operator\s*==').allMatches(source).length;
        final flat = RegExp(
          r'operator ==\(Object other\) \{\s*'
          r'if \(identical\(this, other\)\) return true;',
        ).allMatches(source).length;
        if (flat != overrides) {
          offenders.add('${file.path}: ${overrides - flat} of $overrides');
        }
      }
      expect(
        offenders,
        isEmpty,
        reason: 'Run `dart run tool/flatten_equality.dart` after build_runner.',
      );
    });
  });

  group('WebApiModulesAgentOrderOrder value equality', () {
    WebApiModulesAgentOrderOrder order({
      String? orderId = 'O-1',
      String? modifiedDateTime = '2026-12-03',
      List<String> activityDates = const ['2026-12-01', '2026-12-02'],
    }) => WebApiModulesAgentOrderOrder(
      orderId: orderId,
      orderNumber: 'N-1',
      modifiedDateTime: modifiedDateTime,
      activityDatesAndTimes: [
        for (final d in activityDates)
          WebApiModulesAgentOrderDatesOrderDates(activity: d),
      ],
    );

    test('is reflexive', () {
      final a = order();
      expect(a == a, isTrue);
    });

    test('equal field values compare equal with equal hash codes', () {
      final a = order();
      final b = order();
      expect(identical(a, b), isFalse);
      expect(
        identical(a.activityDatesAndTimes, b.activityDatesAndTimes),
        isFalse,
      );
      expect(a == b, isTrue);
      expect(a.hashCode, b.hashCode);
    });

    test('a different first field compares unequal', () {
      expect(order() == order(orderId: 'O-2'), isFalse);
      expect(order() == order(orderId: null), isFalse);
    });

    test('a different last field compares unequal', () {
      expect(order() == order(modifiedDateTime: '2026-12-04'), isFalse);
    });

    test('list fields compare element by element', () {
      expect(order() == order(activityDates: ['2026-12-01']), isFalse);
      expect(
        order() == order(activityDates: ['2026-12-01', '2026-12-03']),
        isFalse,
      );
    });

    test('a different type compares unequal', () {
      final a = order();
      final Object other = WebApiModulesAgentOrderDatesOrderDates();
      expect(a == other, isFalse);
    });
  });
}
