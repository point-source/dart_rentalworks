import 'package:test/test.dart';

import '../tool/flatten_equality.dart' show flattenEquality;

const _chained = '''
class A {
  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other is A &&
            (identical(other.id, id) ||
                const DeepCollectionEquality().equals(other.id, id)));
  }
}
''';

void main() {
  test('rewrites a chained operator == into early returns', () {
    final result = flattenEquality(_chained);
    expect(result.count, 1);
    expect(result.source, '''
class A {
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! A) return false;
    if (!(identical(other.id, id) ||
        const DeepCollectionEquality().equals(other.id, id))) {
      return false;
    }
    return true;
  }
}
''');
    expect(flattenEquality(result.source).count, 0);
  });

  test('rejects a chain whose right-hand side is not parenthesized', () {
    final negated = _chained.replaceFirst('||\n        (', '||\n        !(');
    expect(() => flattenEquality(negated), throwsFormatException);
  });
}
