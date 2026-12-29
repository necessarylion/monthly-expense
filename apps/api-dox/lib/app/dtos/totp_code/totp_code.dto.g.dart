// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totp_code.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [TotpCode].
const DtoSchema<TotpCode> $TotpCodeDto = _$TotpCodeDto();

class _$TotpCodeDto extends DtoSchema<TotpCode>
    implements JsonObjectWriter, JsonObjectReader {
  const _$TotpCodeDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['code']);
  static final JsonRun _codeKey = JsonRun('{"code":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => TotpCode;

  @override
  String get name => 'TotpCode';

  @override
  bool get usesRequiredWhen => false;

  @override
  TotpCode? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // code: String
    Object? code = state.string(
      state.read(input, 'code'),
      path,
      'code',
      _messages,
      trim: true,
    );
    if (code == null || code is Undefined)
      state.required(path, 'code', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (code is String) {
      if (!(code.runes.length == 6)) {
        state.fail(
          path,
          'code',
          IssueCodes.length,
          DefaultMessages.length,
          code,
          params: const <String, Object?>{'length': 6},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return TotpCode(code: code as String);
  }

  @override
  TotpCode? readObject(JsonBodyReader $reader, DtoState state) {
    String? code;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x203a2265646f6322) {
        $p += 8;
      } else if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a2265646f6322) {
        $p += 7;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      code = _read0($reader, state);
      $p = $reader.here;
      $last = 1;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, code);
    }
    return _readRest($reader, state, $last, $p, code);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static TotpCode? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    String? code,
  ) {
    _$TotpCodeDraft $o = _$TotpCodeDraft()..code = code;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a2265646f6322) {
            int $at = $reader.spaceAt($p + 7);
            $reader.here = $at;
            $o.code = _read0($reader, state);
            $p = $reader.here;
            $last = 1;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.code = _read0($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.code);
  }

  static String _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? code;
    code = state.string($reader.string(), path, 'code', _messages, trim: true);
    if (code == null || code is Undefined) $reader.giveUp();

    return code as String;
  }

  @pragma('vm:prefer-inline')
  static TotpCode? _make(JsonBodyReader $reader, DtoState state, Object? code) {
    const List<Object> path = <Object>[];
    if (code == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
    if (code is String) {
      if (!(code.runes.length == 6)) {
        state.fail(
          path,
          'code',
          IssueCodes.length,
          DefaultMessages.length,
          code,
          params: const <String, Object?>{'length': 6},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return TotpCode(code: code as String);
  }

  @override
  TotpCode fromMap(Map<String, dynamic> map) {
    return TotpCode(code: map['code'] as String);
  }

  @override
  Map<String, dynamic> toMap(TotpCode dto) {
    return <String, dynamic>{'code': dto.code};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeTotpCode(object as TotpCode, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'TotpCode',
      'properties': <String, dynamic>{
        'code': <String, dynamic>{
          'type': 'string',
          'minLength': 6,
          'maxLength': 6,
        },
      },
      'required': <dynamic>['code'],
    };
  }
}

/// Writes the JSON of [TotpCode], as `toMap()` gives it.
void $writeTotpCode(TotpCode dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a2265646f63227b);
    writer.word(at + 8, 0x22);
    at += 9;
    at = writer.putText(at, dto.code);
    writer.word(at, 0x7d22);
    at += 2;
    writer.end(at);
    return;
  }
  writer.run(_$TotpCodeDto._codeKey);
  writer.string(dto.code);
  writer.run(_$TotpCodeDto._end);
}

/// The values of a [TotpCode] while its JSON is read.
final class _$TotpCodeDraft {
  String? code;
}
