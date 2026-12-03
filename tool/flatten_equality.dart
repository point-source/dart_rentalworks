// Rewrites the `operator ==` overrides that swagger_dart_code_generator emits
// into one early-return statement per field.
//
// The generator writes each override as a single `&&` chain across every
// field. dart2js compiles that chain into nested `if` blocks, one level per
// field, so the largest models nest more than 500 levels deep. Some JavaScript
// engines overflow their stack compiling that (Gecko 161 fails to load the
// app with "too much recursion"). Separate statements compile to flat code.
//
// The rewrite keeps the generated comparison for every field, in the same
// order, so equality results are unchanged.
//
// Run after every code generation:
//
//   dart run build_runner build --delete-conflicting-outputs
//   dart run tool/flatten_equality.dart
//
// Already-rewritten overrides are left alone, so running it twice is safe. It
// exits with an error, writing nothing, if an override has an unexpected shape.

import 'dart:io';

const _header = '  bool operator ==(Object other) {\n';
const _chainStart = 'return identical(this, other) ||';
const _flatStart = 'if (identical(this, other)) return true;';

void main(List<String> args) {
  final dir = Directory(args.isEmpty ? 'lib/generated_code' : args.first);
  final files =
      dir
          .listSync()
          .whereType<File>()
          .where((f) => f.path.endsWith('.dart'))
          .toList()
        ..sort((a, b) => a.path.compareTo(b.path));

  final updates = <File, String>{};
  var rewritten = 0;
  for (final file in files) {
    final source = file.readAsStringSync();
    try {
      final result = flattenEquality(source);
      if (result.count > 0) {
        updates[file] = result.source;
        rewritten += result.count;
      }
    } on FormatException catch (e) {
      stderr.writeln('${file.path}: ${e.message}');
      exitCode = 1;
      return;
    }
  }

  updates.forEach((file, source) => file.writeAsStringSync(source));
  print('Rewrote $rewritten operator == overrides in ${updates.length} files.');
}

/// Returns [source] with every chained `operator ==` rewritten, and how many
/// were rewritten.
({String source, int count}) flattenEquality(String source) {
  final out = StringBuffer();
  var count = 0;
  var pos = 0;
  while (true) {
    final start = source.indexOf(_header, pos);
    if (start < 0) break;
    final bodyStart = start + _header.length;
    var first = bodyStart;
    while (source.startsWith(' ', first)) {
      first++;
    }

    if (source.startsWith(_flatStart, first)) {
      out.write(source.substring(pos, bodyStart));
      pos = bodyStart;
      continue;
    }
    if (!source.startsWith(_chainStart, first)) {
      throw FormatException('unexpected operator == at offset $start');
    }

    final chain = _parseChain(source, first);
    out
      ..write(source.substring(pos, bodyStart))
      ..write(_emit(chain.className, chain.fields));
    pos = chain.end;
    count++;
  }
  out.write(source.substring(pos));

  return (source: out.toString(), count: count);
}

final _typeCheck = RegExp(r'^other is ([\w$]+)$');
final _fieldCheck = RegExp(
  r'^\(identical\(other\.([\w$]+),\1,?\)\|\|'
  r'constDeepCollectionEquality\(\)\.equals\(other\.\1,\1,?\)\)$',
);

/// Parses `return identical(this, other) || (other is X && ...);\n  }` that
/// starts at [at]. Returns the class, the fields in order, and the offset just
/// past the closing brace of the method.
({String className, List<String> fields, int end}) _parseChain(
  String source,
  int at,
) {
  final opening = RegExp(
    r'\s*\(',
  ).matchAsPrefix(source, at + _chainStart.length);
  if (opening == null) {
    throw FormatException('unexpected operator == at offset $at');
  }
  final open = opening.end - 1;
  final close = _matchingParen(source, open);
  final tail = RegExp(r';\s*\}').matchAsPrefix(source, close + 1);
  if (tail == null) {
    throw FormatException('unexpected end of operator == at offset $at');
  }

  final terms = _splitTopLevelAnd(source.substring(open + 1, close));
  final type = _typeCheck.firstMatch(
    terms.first.replaceAll(RegExp(r'\s+'), ' ').trim(),
  );
  if (type == null) {
    throw FormatException('unexpected type check at offset $at');
  }

  final fields = <String>[];
  for (final term in terms.skip(1)) {
    final field = _fieldCheck.firstMatch(term.replaceAll(RegExp(r'\s+'), ''));
    if (field == null) {
      throw FormatException('unexpected field comparison at offset $at');
    }
    fields.add(field.group(1)!);
  }

  return (className: type.group(1)!, fields: fields, end: tail.end);
}

int _matchingParen(String source, int open) {
  var depth = 0;
  for (var i = open; i < source.length; i++) {
    final c = source[i];
    if (c == '(') depth++;
    if (c == ')' && --depth == 0) return i;
  }
  throw FormatException('unbalanced parentheses at offset $open');
}

List<String> _splitTopLevelAnd(String expression) {
  final terms = <String>[];
  var depth = 0;
  var start = 0;
  for (var i = 0; i < expression.length; i++) {
    final c = expression[i];
    if (c == '(') depth++;
    if (c == ')') depth--;
    if (depth == 0 && expression.startsWith('&&', i)) {
      terms.add(expression.substring(start, i));
      start = i + 2;
      i++;
    }
  }
  terms.add(expression.substring(start));

  return terms;
}

// The emitted lines match what `dart format` produces, so formatting the
// generated files afterwards leaves the rewritten overrides unchanged.
String _emit(String className, List<String> fields) {
  final b = StringBuffer()
    ..writeln('    $_flatStart')
    ..writeln(_typeCheckLines(className));
  for (final f in fields) {
    b
      ..writeln(_identicalLines(f))
      ..writeln(_equalsLines(f))
      ..writeln('      return false;')
      ..writeln('    }');
  }
  b
    ..writeln('    return true;')
    ..write('  }');

  return b.toString();
}

String _typeCheckLines(String className) {
  final line = '    if (other is! $className) return false;';
  if (line.length <= 80) return line;
  final head = '    if (other is! $className) {';

  return '${head.length <= 80 ? head : '    if (other\n        is! $className) {'}\n'
      '      return false;\n'
      '    }';
}

String _identicalLines(String f) {
  final line = '    if (!(identical(other.$f, $f) ||';
  if (line.length <= 80) return line;

  return '    if (!(identical(\n'
      '${_otherArgument(f)}\n'
      '          $f,\n'
      '        ) ||';
}

String _equalsLines(String f) {
  final line =
      '        const DeepCollectionEquality().equals(other.$f, $f))) {';
  if (line.length <= 80) return line;

  return '        const DeepCollectionEquality().equals(\n'
      '${_otherArgument(f)}\n'
      '          $f,\n'
      '        ))) {';
}

String _otherArgument(String f) {
  final line = '          other.$f,';
  if (line.length <= 80) return line;

  return '          other\n              .$f,';
}
