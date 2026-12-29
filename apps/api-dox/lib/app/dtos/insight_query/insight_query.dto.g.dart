// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insight_query.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [InsightQuery].
const DtoSchema<InsightQuery> $InsightQueryDto = _$InsightQueryDto();

class _$InsightQueryDto extends DtoSchema<InsightQuery>
    implements JsonObjectWriter, JsonObjectReader {
  const _$InsightQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['month', 'lang']);
  static final JsonRun _monthKey = JsonRun('{"month":');
  static final JsonRun _langKey = JsonRun(',"lang":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => InsightQuery;

  @override
  String get name => 'InsightQuery';

  @override
  Source get source => Source.query;

  @override
  bool get usesRequiredWhen => false;

  @override
  InsightQuery? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // month: String?
    Object? month = state.string(
      state.read(input, 'month'),
      path,
      'month',
      _messages,
    );
    // lang: String?
    Object? lang = state.string(
      state.read(input, 'lang'),
      path,
      'lang',
      _messages,
    );
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (month is String) {
      if (!(const DateFormatted('Y-m')
          .check(month, state.context(path, 'month', month)))) {
        state.failRule(
          const DateFormatted('Y-m'),
          path,
          'month',
          month,
          _messages,
        );
      }
    }
    if (lang is String) {
      if (!(const <String>{'en', 'my'}.contains(lang))) {
        state.fail(
          path,
          'lang',
          IssueCodes.inList,
          DefaultMessages.inList,
          lang,
          params: const <String, Object?>{'values': 'en, and my'},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return InsightQuery(
      month: month is Undefined ? null : month as String?,
      lang: lang is Undefined ? null : lang as String?,
    );
  }

  @override
  InsightQuery? readObject(JsonBodyReader $reader, DtoState state) {
    Object? month = undefined;
    Object? lang = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x3a2268746e6f6d22 &&
            $reader.wordAt($p + 1) == 0x203a2268746e6f6d) {
          $p += 9;
        } else if ($reader.wordAt($p) == 0x3a2268746e6f6d22) {
          $p += 8;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            month = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            month = _read0($reader, state);
            $p = $reader.here;
          }
          $last = 1;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x3a22676e616c222c) {
          $p += 8;
        } else if ($reader.wordAt($p) == 0x22676e616c22202c &&
            $reader.wordAt($p + 2) == 0x203a22676e616c22) {
          $p += 10;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            lang = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            lang = _read1($reader, state);
            $p = $reader.here;
          }
          $last = 2;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, month, lang);
    }
    return _readRest($reader, state, $last, $p, month, lang);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static InsightQuery? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? month,
    Object? lang,
  ) {
    _$InsightQueryDraft $o = _$InsightQueryDraft()
      ..month = month
      ..lang = lang;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x3a2268746e6f6d22) {
            int $at = $reader.spaceAt($p + 8);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.month = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 1;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.month = _read0($reader, state);
              $p = $reader.here;
              $last = 1;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 1:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22676e616c22) {
            int $at = $reader.spaceAt($p + 7);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.lang = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 2;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.lang = _read1($reader, state);
              $p = $reader.here;
              $last = 2;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.month = _read0($reader, state);
        case 1:
          $o.lang = _read1($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.month, $o.lang);
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? month;
    month = state.string($reader.string(), path, 'month', _messages);

    return month;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? lang;
    lang = state.string($reader.string(), path, 'lang', _messages);

    return lang;
  }

  @pragma('vm:prefer-inline')
  static InsightQuery? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? month,
    Object? lang,
  ) {
    const List<Object> path = <Object>[];
    $reader.end();
    int issuesBefore = state.issues.length;
    if (month is String) {
      if (!(const DateFormatted('Y-m')
          .check(month, state.context(path, 'month', month)))) {
        state.failRule(
          const DateFormatted('Y-m'),
          path,
          'month',
          month,
          _messages,
        );
      }
    }
    if (lang is String) {
      if (!(const <String>{'en', 'my'}.contains(lang))) {
        state.fail(
          path,
          'lang',
          IssueCodes.inList,
          DefaultMessages.inList,
          lang,
          params: const <String, Object?>{'values': 'en, and my'},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return InsightQuery(
      month: month is Undefined ? null : month as String?,
      lang: lang is Undefined ? null : lang as String?,
    );
  }

  @override
  InsightQuery fromMap(Map<String, dynamic> map) {
    return InsightQuery(
      month: map['month'] == null ? null : (map['month'] as String),
      lang: map['lang'] == null ? null : (map['lang'] as String),
    );
  }

  @override
  Map<String, dynamic> toMap(InsightQuery dto) {
    return <String, dynamic>{'month': dto.month, 'lang': dto.lang};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeInsightQuery(object as InsightQuery, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'InsightQuery',
      'properties': <String, dynamic>{
        'month': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
        },
        'lang': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'enum': <dynamic>['en', 'my'],
          'description': 'The app language, so Claude writes in it.',
        },
      },
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'month',
    ], const DateFormatted('Y-m').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [InsightQuery], as `toMap()` gives it.
void $writeInsightQuery(InsightQuery dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x2268746e6f6d227b);
    writer.word(at + 8, 0x3a);
    at += 9;
    writer.end(at);
    writer.string(dto.month);
    at = writer.begin();
    writer.word(at, 0x3a22676e616c222c);
    at += 8;
    writer.end(at);
    writer.string(dto.lang);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$InsightQueryDto._monthKey);
  writer.string(dto.month);
  writer.run(_$InsightQueryDto._langKey);
  writer.string(dto.lang);
  writer.run(_$InsightQueryDto._end);
}

/// The values of a [InsightQuery] while its JSON is read.
final class _$InsightQueryDraft {
  Object? month = undefined;
  Object? lang = undefined;
}
