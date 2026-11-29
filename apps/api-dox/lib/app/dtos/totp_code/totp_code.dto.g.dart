// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'totp_code.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [TotpCode].
const DtoSchema<TotpCode> $TotpCodeDto = _$TotpCodeDto();

class _$TotpCodeDto extends DtoSchema<TotpCode> implements JsonObjectWriter {
  const _$TotpCodeDto();

  static const Map<String, String> _messages = <String, String>{};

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
  writer.run(_$TotpCodeDto._codeKey);
  writer.string(dto.code);
  writer.run(_$TotpCodeDto._end);
}
