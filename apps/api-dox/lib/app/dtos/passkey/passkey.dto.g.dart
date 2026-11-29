// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [AddPasskey].
const DtoSchema<AddPasskey> $AddPasskeyDto = _$AddPasskeyDto();

class _$AddPasskeyDto extends DtoSchema<AddPasskey>
    implements JsonObjectWriter {
  const _$AddPasskeyDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _credentialIdKey = JsonRun('{"credentialId":');
  static final JsonRun _clientDataJsonKey = JsonRun(',"clientDataJson":');
  static final JsonRun _authenticatorDataKey = JsonRun(',"authenticatorData":');
  static final JsonRun _publicKeyKey = JsonRun(',"publicKey":');
  static final JsonRun _publicKeyAlgorithmKey = JsonRun(
    ',"publicKeyAlgorithm":',
  );
  static final JsonRun _nameKey = JsonRun(',"name":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => AddPasskey;

  @override
  String get name => 'AddPasskey';

  @override
  bool get usesRequiredWhen => false;

  @override
  AddPasskey? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // credentialId: String
    Object? credentialId = state.string(
      state.read(input, 'credentialId'),
      path,
      'credentialId',
      _messages,
    );
    if (credentialId == null || credentialId is Undefined)
      state.required(path, 'credentialId', _messages);
    // clientDataJson: String
    Object? clientDataJson = state.string(
      state.read(input, 'clientDataJson'),
      path,
      'clientDataJson',
      _messages,
    );
    if (clientDataJson == null || clientDataJson is Undefined)
      state.required(path, 'clientDataJson', _messages);
    // authenticatorData: String
    Object? authenticatorData = state.string(
      state.read(input, 'authenticatorData'),
      path,
      'authenticatorData',
      _messages,
    );
    if (authenticatorData == null || authenticatorData is Undefined)
      state.required(path, 'authenticatorData', _messages);
    // publicKey: String
    Object? publicKey = state.string(
      state.read(input, 'publicKey'),
      path,
      'publicKey',
      _messages,
    );
    if (publicKey == null || publicKey is Undefined)
      state.required(path, 'publicKey', _messages);
    // publicKeyAlgorithm: int
    Object? publicKeyAlgorithm = state.integer(
      state.read(input, 'publicKeyAlgorithm'),
      path,
      'publicKeyAlgorithm',
      _messages,
    );
    if (publicKeyAlgorithm == null || publicKeyAlgorithm is Undefined)
      state.required(path, 'publicKeyAlgorithm', _messages);
    // name: String
    Object? name = state.string(
      state.read(input, 'name'),
      path,
      'name',
      _messages,
      trim: true,
    );
    if (name == null || name is Undefined)
      state.required(path, 'name', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (credentialId is String) {
      if (!(credentialId.runes.length >= 1 &&
          credentialId.runes.length <= 1400)) {
        state.fail(
          path,
          'credentialId',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          credentialId,
          params: const <String, Object?>{'min': 1, 'max': 1400},
          messages: _messages,
        );
      }
    }
    if (clientDataJson is String) {
      if (!(clientDataJson.runes.length >= 1 &&
          clientDataJson.runes.length <= 10000)) {
        state.fail(
          path,
          'clientDataJson',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          clientDataJson,
          params: const <String, Object?>{'min': 1, 'max': 10000},
          messages: _messages,
        );
      }
    }
    if (authenticatorData is String) {
      if (!(authenticatorData.runes.length >= 1 &&
          authenticatorData.runes.length <= 10000)) {
        state.fail(
          path,
          'authenticatorData',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          authenticatorData,
          params: const <String, Object?>{'min': 1, 'max': 10000},
          messages: _messages,
        );
      }
    }
    if (publicKey is String) {
      if (!(publicKey.runes.length >= 1 && publicKey.runes.length <= 1000)) {
        state.fail(
          path,
          'publicKey',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          publicKey,
          params: const <String, Object?>{'min': 1, 'max': 1000},
          messages: _messages,
        );
      }
    }
    if (name is String) {
      if (!(name.runes.length >= 1 && name.runes.length <= 200)) {
        state.fail(
          path,
          'name',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          name,
          params: const <String, Object?>{'min': 1, 'max': 200},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return AddPasskey(
      credentialId: credentialId as String,
      clientDataJson: clientDataJson as String,
      authenticatorData: authenticatorData as String,
      publicKey: publicKey as String,
      publicKeyAlgorithm: publicKeyAlgorithm as int,
      name: name as String,
    );
  }

  @override
  AddPasskey fromMap(Map<String, dynamic> map) {
    return AddPasskey(
      credentialId: map['credentialId'] as String,
      clientDataJson: map['clientDataJson'] as String,
      authenticatorData: map['authenticatorData'] as String,
      publicKey: map['publicKey'] as String,
      publicKeyAlgorithm: (map['publicKeyAlgorithm'] as num).toInt(),
      name: map['name'] as String,
    );
  }

  @override
  Map<String, dynamic> toMap(AddPasskey dto) {
    return <String, dynamic>{
      'credentialId': dto.credentialId,
      'clientDataJson': dto.clientDataJson,
      'authenticatorData': dto.authenticatorData,
      'publicKey': dto.publicKey,
      'publicKeyAlgorithm': dto.publicKeyAlgorithm,
      'name': dto.name,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeAddPasskey(object as AddPasskey, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'AddPasskey',
      'properties': <String, dynamic>{
        'credentialId': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 1400,
        },
        'clientDataJson': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 10000,
        },
        'authenticatorData': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 10000,
        },
        'publicKey': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 1000,
          'description': '`response.getPublicKey()`: SubjectPublicKeyInfo DER.',
        },
        'publicKeyAlgorithm': <String, dynamic>{
          'type': 'integer',
          'description':
              '`response.getPublicKeyAlgorithm()`, a COSE id like -7.',
        },
        'name': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 200,
        },
      },
      'required': <dynamic>[
        'credentialId',
        'clientDataJson',
        'authenticatorData',
        'publicKey',
        'publicKeyAlgorithm',
        'name',
      ],
    };
  }
}

/// Writes the JSON of [AddPasskey], as `toMap()` gives it.
void $writeAddPasskey(AddPasskey dto, JsonWriter writer) {
  writer.run(_$AddPasskeyDto._credentialIdKey);
  writer.string(dto.credentialId);
  writer.run(_$AddPasskeyDto._clientDataJsonKey);
  writer.string(dto.clientDataJson);
  writer.run(_$AddPasskeyDto._authenticatorDataKey);
  writer.string(dto.authenticatorData);
  writer.run(_$AddPasskeyDto._publicKeyKey);
  writer.string(dto.publicKey);
  writer.run(_$AddPasskeyDto._publicKeyAlgorithmKey);
  writer.integer(dto.publicKeyAlgorithm);
  writer.run(_$AddPasskeyDto._nameKey);
  writer.string(dto.name);
  writer.run(_$AddPasskeyDto._end);
}

/// The checks, the converter and the JSON Schema of [PasskeyLogin].
const DtoSchema<PasskeyLogin> $PasskeyLoginDto = _$PasskeyLoginDto();

class _$PasskeyLoginDto extends DtoSchema<PasskeyLogin>
    implements JsonObjectWriter {
  const _$PasskeyLoginDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _credentialIdKey = JsonRun('{"credentialId":');
  static final JsonRun _clientDataJsonKey = JsonRun(',"clientDataJson":');
  static final JsonRun _authenticatorDataKey = JsonRun(',"authenticatorData":');
  static final JsonRun _signatureKey = JsonRun(',"signature":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => PasskeyLogin;

  @override
  String get name => 'PasskeyLogin';

  @override
  bool get usesRequiredWhen => false;

  @override
  PasskeyLogin? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // credentialId: String
    Object? credentialId = state.string(
      state.read(input, 'credentialId'),
      path,
      'credentialId',
      _messages,
    );
    if (credentialId == null || credentialId is Undefined)
      state.required(path, 'credentialId', _messages);
    // clientDataJson: String
    Object? clientDataJson = state.string(
      state.read(input, 'clientDataJson'),
      path,
      'clientDataJson',
      _messages,
    );
    if (clientDataJson == null || clientDataJson is Undefined)
      state.required(path, 'clientDataJson', _messages);
    // authenticatorData: String
    Object? authenticatorData = state.string(
      state.read(input, 'authenticatorData'),
      path,
      'authenticatorData',
      _messages,
    );
    if (authenticatorData == null || authenticatorData is Undefined)
      state.required(path, 'authenticatorData', _messages);
    // signature: String
    Object? signature = state.string(
      state.read(input, 'signature'),
      path,
      'signature',
      _messages,
    );
    if (signature == null || signature is Undefined)
      state.required(path, 'signature', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (credentialId is String) {
      if (!(credentialId.runes.length >= 1 &&
          credentialId.runes.length <= 1400)) {
        state.fail(
          path,
          'credentialId',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          credentialId,
          params: const <String, Object?>{'min': 1, 'max': 1400},
          messages: _messages,
        );
      }
    }
    if (clientDataJson is String) {
      if (!(clientDataJson.runes.length >= 1 &&
          clientDataJson.runes.length <= 10000)) {
        state.fail(
          path,
          'clientDataJson',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          clientDataJson,
          params: const <String, Object?>{'min': 1, 'max': 10000},
          messages: _messages,
        );
      }
    }
    if (authenticatorData is String) {
      if (!(authenticatorData.runes.length >= 1 &&
          authenticatorData.runes.length <= 10000)) {
        state.fail(
          path,
          'authenticatorData',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          authenticatorData,
          params: const <String, Object?>{'min': 1, 'max': 10000},
          messages: _messages,
        );
      }
    }
    if (signature is String) {
      if (!(signature.runes.length >= 1 && signature.runes.length <= 1000)) {
        state.fail(
          path,
          'signature',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          signature,
          params: const <String, Object?>{'min': 1, 'max': 1000},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return PasskeyLogin(
      credentialId: credentialId as String,
      clientDataJson: clientDataJson as String,
      authenticatorData: authenticatorData as String,
      signature: signature as String,
    );
  }

  @override
  PasskeyLogin fromMap(Map<String, dynamic> map) {
    return PasskeyLogin(
      credentialId: map['credentialId'] as String,
      clientDataJson: map['clientDataJson'] as String,
      authenticatorData: map['authenticatorData'] as String,
      signature: map['signature'] as String,
    );
  }

  @override
  Map<String, dynamic> toMap(PasskeyLogin dto) {
    return <String, dynamic>{
      'credentialId': dto.credentialId,
      'clientDataJson': dto.clientDataJson,
      'authenticatorData': dto.authenticatorData,
      'signature': dto.signature,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writePasskeyLogin(object as PasskeyLogin, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'PasskeyLogin',
      'properties': <String, dynamic>{
        'credentialId': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 1400,
        },
        'clientDataJson': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 10000,
        },
        'authenticatorData': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 10000,
        },
        'signature': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 1000,
        },
      },
      'required': <dynamic>[
        'credentialId',
        'clientDataJson',
        'authenticatorData',
        'signature',
      ],
    };
  }
}

/// Writes the JSON of [PasskeyLogin], as `toMap()` gives it.
void $writePasskeyLogin(PasskeyLogin dto, JsonWriter writer) {
  writer.run(_$PasskeyLoginDto._credentialIdKey);
  writer.string(dto.credentialId);
  writer.run(_$PasskeyLoginDto._clientDataJsonKey);
  writer.string(dto.clientDataJson);
  writer.run(_$PasskeyLoginDto._authenticatorDataKey);
  writer.string(dto.authenticatorData);
  writer.run(_$PasskeyLoginDto._signatureKey);
  writer.string(dto.signature);
  writer.run(_$PasskeyLoginDto._end);
}
