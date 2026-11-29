// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'smart_add.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [SmartAddText].
const DtoSchema<SmartAddText> $SmartAddTextDto = _$SmartAddTextDto();

class _$SmartAddTextDto extends DtoSchema<SmartAddText>
    implements JsonObjectWriter {
  const _$SmartAddTextDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _textKey = JsonRun('{"text":');
  static final JsonRun _todayKey = JsonRun(',"today":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => SmartAddText;

  @override
  String get name => 'SmartAddText';

  @override
  bool get usesRequiredWhen => false;

  @override
  SmartAddText? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // text: String
    Object? text = state.string(
      state.read(input, 'text'),
      path,
      'text',
      _messages,
      trim: true,
    );
    if (text == null || text is Undefined)
      state.required(path, 'text', _messages);
    // today: String
    Object? today = state.string(
      state.read(input, 'today'),
      path,
      'today',
      _messages,
    );
    if (today == null || today is Undefined)
      state.required(path, 'today', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (text is String) {
      if (!(text.runes.length >= 1 && text.runes.length <= 500)) {
        state.fail(
          path,
          'text',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          text,
          params: const <String, Object?>{'min': 1, 'max': 500},
          messages: _messages,
        );
      }
    }
    if (today is String) {
      if (!(const DateFormatted('Y-m-d')
          .check(today, state.context(path, 'today', today)))) {
        state.failRule(
          const DateFormatted('Y-m-d'),
          path,
          'today',
          today,
          _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return SmartAddText(text: text as String, today: today as String);
  }

  @override
  SmartAddText fromMap(Map<String, dynamic> map) {
    return SmartAddText(
      text: map['text'] as String,
      today: map['today'] as String,
    );
  }

  @override
  Map<String, dynamic> toMap(SmartAddText dto) {
    return <String, dynamic>{'text': dto.text, 'today': dto.today};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeSmartAddText(object as SmartAddText, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'SmartAddText',
      'properties': <String, dynamic>{
        'text': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 500,
        },
        'today': <String, dynamic>{
          'type': 'string',
          'description':
              'The user\'s today, so a late-night add lands on their day.',
        },
      },
      'required': <dynamic>['text', 'today'],
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'today',
    ], const DateFormatted('Y-m-d').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [SmartAddText], as `toMap()` gives it.
void $writeSmartAddText(SmartAddText dto, JsonWriter writer) {
  writer.run(_$SmartAddTextDto._textKey);
  writer.string(dto.text);
  writer.run(_$SmartAddTextDto._todayKey);
  writer.string(dto.today);
  writer.run(_$SmartAddTextDto._end);
}
