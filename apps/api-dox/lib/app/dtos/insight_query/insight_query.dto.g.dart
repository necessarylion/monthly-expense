// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'insight_query.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [InsightQuery].
const DtoSchema<InsightQuery> $InsightQueryDto = _$InsightQueryDto();

class _$InsightQueryDto extends DtoSchema<InsightQuery>
    implements JsonObjectWriter {
  const _$InsightQueryDto();

  static const Map<String, String> _messages = <String, String>{};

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
  writer.run(_$InsightQueryDto._monthKey);
  writer.string(dto.month);
  writer.run(_$InsightQueryDto._langKey);
  writer.string(dto.lang);
  writer.run(_$InsightQueryDto._end);
}
