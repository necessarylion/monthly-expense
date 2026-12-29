// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'smart_add.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [SmartAddText].
const DtoSchema<SmartAddText> $SmartAddTextDto = _$SmartAddTextDto();

class _$SmartAddTextDto extends DtoSchema<SmartAddText>
    implements JsonObjectWriter, JsonObjectReader {
  const _$SmartAddTextDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['text', 'today']);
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
  SmartAddText? readObject(JsonBodyReader $reader, DtoState state) {
    String? text;
    String? today;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x203a227478657422) {
        $p += 8;
      } else if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a227478657422) {
        $p += 7;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      text = _read0($reader, state);
      $p = $reader.here;
      $last = 1;
      if ($reader.wordAt($p) == 0x227961646f74222c &&
          $reader.wordAt($p + 1) == 0x3a227961646f7422) {
        $p += 9;
      } else if ($reader.wordAt($p) == 0x7961646f7422202c &&
          $reader.wordAt($p + 3) == 0x203a227961646f74) {
        $p += 11;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        today = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        today = _read1($reader, state);
        $p = $reader.here;
      }
      $last = 2;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, text, today);
    }
    return _readRest($reader, state, $last, $p, text, today);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static SmartAddText? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    String? text,
    String? today,
  ) {
    _$SmartAddTextDraft $o = _$SmartAddTextDraft()
      ..text = text
      ..today = today;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a227478657422) {
            int $at = $reader.spaceAt($p + 7);
            $reader.here = $at;
            $o.text = _read0($reader, state);
            $p = $reader.here;
            $last = 1;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 1:
          if ($reader.wordAt($p) == 0x3a227961646f7422) {
            int $at = $reader.spaceAt($p + 8);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.today = $reader.textAt($at + 1);
              $p = $reader.to;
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
          $o.text = _read0($reader, state);
        case 1:
          $o.today = _read1($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.text, $o.today);
  }

  static String _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? text;
    text = state.string($reader.string(), path, 'text', _messages, trim: true);
    if (text == null || text is Undefined) $reader.giveUp();

    return text as String;
  }

  static String _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? today;
    today = state.string($reader.string(), path, 'today', _messages);
    if (today == null || today is Undefined) $reader.giveUp();

    return today as String;
  }

  @pragma('vm:prefer-inline')
  static SmartAddText? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? text,
    Object? today,
  ) {
    const List<Object> path = <Object>[];
    if (text == null) $reader.giveUp();
    if (today == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a2274786574227b);
    writer.word(at + 8, 0x22);
    at += 9;
    at = writer.putText(at, dto.text);
    writer.word(at, 0x7961646f74222c22);
    writer.word(at + 8, 0x223a22);
    at += 11;
    at = writer.putText(at, dto.today);
    writer.word(at, 0x7d22);
    at += 2;
    writer.end(at);
    return;
  }
  writer.run(_$SmartAddTextDto._textKey);
  writer.string(dto.text);
  writer.run(_$SmartAddTextDto._todayKey);
  writer.string(dto.today);
  writer.run(_$SmartAddTextDto._end);
}

/// The values of a [SmartAddText] while its JSON is read.
final class _$SmartAddTextDraft {
  String? text;
  String? today;
}
