// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'oauth.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [OauthClientQuery].
const DtoSchema<OauthClientQuery> $OauthClientQueryDto =
    _$OauthClientQueryDto();

class _$OauthClientQueryDto extends DtoSchema<OauthClientQuery>
    implements JsonObjectWriter {
  const _$OauthClientQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _clientIdKey = JsonRun('{"client_id":');
  static final JsonRun _redirectUriKey = JsonRun(',"redirect_uri":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => OauthClientQuery;

  @override
  String get name => 'OauthClientQuery';

  @override
  Source get source => Source.query;

  @override
  bool get usesRequiredWhen => false;

  @override
  OauthClientQuery? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // clientId: String
    Object? clientId = state.string(
      state.read(input, 'client_id'),
      path,
      'client_id',
      _messages,
    );
    if (clientId == null || clientId is Undefined)
      state.required(path, 'client_id', _messages);
    // redirectUri: String
    Object? redirectUri = state.string(
      state.read(input, 'redirect_uri'),
      path,
      'redirect_uri',
      _messages,
    );
    if (redirectUri == null || redirectUri is Undefined)
      state.required(path, 'redirect_uri', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (clientId is String) {
      if (!(clientId.runes.length >= 1 && clientId.runes.length <= 2000)) {
        state.fail(
          path,
          'client_id',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          clientId,
          params: const <String, Object?>{'min': 1, 'max': 2000},
          messages: _messages,
        );
      }
    }
    if (redirectUri is String) {
      if (!(redirectUri.runes.length >= 1 &&
          redirectUri.runes.length <= 2000)) {
        state.fail(
          path,
          'redirect_uri',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          redirectUri,
          params: const <String, Object?>{'min': 1, 'max': 2000},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return OauthClientQuery(
      clientId: clientId as String,
      redirectUri: redirectUri as String,
    );
  }

  @override
  OauthClientQuery fromMap(Map<String, dynamic> map) {
    return OauthClientQuery(
      clientId: map['client_id'] as String,
      redirectUri: map['redirect_uri'] as String,
    );
  }

  @override
  Map<String, dynamic> toMap(OauthClientQuery dto) {
    return <String, dynamic>{
      'client_id': dto.clientId,
      'redirect_uri': dto.redirectUri,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeOauthClientQuery(object as OauthClientQuery, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'OauthClientQuery',
      'properties': <String, dynamic>{
        'client_id': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 2000,
        },
        'redirect_uri': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 2000,
        },
      },
      'required': <dynamic>['client_id', 'redirect_uri'],
    };
  }
}

/// Writes the JSON of [OauthClientQuery], as `toMap()` gives it.
void $writeOauthClientQuery(OauthClientQuery dto, JsonWriter writer) {
  writer.run(_$OauthClientQueryDto._clientIdKey);
  writer.string(dto.clientId);
  writer.run(_$OauthClientQueryDto._redirectUriKey);
  writer.string(dto.redirectUri);
  writer.run(_$OauthClientQueryDto._end);
}

/// The checks, the converter and the JSON Schema of [ApproveOauth].
const DtoSchema<ApproveOauth> $ApproveOauthDto = _$ApproveOauthDto();

class _$ApproveOauthDto extends DtoSchema<ApproveOauth>
    implements JsonObjectWriter {
  const _$ApproveOauthDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _clientIdKey = JsonRun('{"clientId":');
  static final JsonRun _redirectUriKey = JsonRun(',"redirectUri":');
  static final JsonRun _codeChallengeKey = JsonRun(',"codeChallenge":');
  static final JsonRun _codeChallengeMethodKey = JsonRun(
    ',"codeChallengeMethod":',
  );
  static final JsonRun _stateKey = JsonRun(',"state":');
  static final JsonRun _resourceKey = JsonRun(',"resource":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => ApproveOauth;

  @override
  String get name => 'ApproveOauth';

  @override
  bool get usesRequiredWhen => false;

  @override
  ApproveOauth? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // clientId: String
    Object? clientId = state.string(
      state.read(input, 'clientId', emptyToNull: true),
      path,
      'clientId',
      _messages,
    );
    if (clientId == null || clientId is Undefined)
      state.required(path, 'clientId', _messages);
    // redirectUri: String
    Object? redirectUri = state.string(
      state.read(input, 'redirectUri', emptyToNull: true),
      path,
      'redirectUri',
      _messages,
    );
    if (redirectUri == null || redirectUri is Undefined)
      state.required(path, 'redirectUri', _messages);
    // codeChallenge: String
    Object? codeChallenge = state.string(
      state.read(input, 'codeChallenge', emptyToNull: true),
      path,
      'codeChallenge',
      _messages,
    );
    if (codeChallenge == null || codeChallenge is Undefined)
      state.required(path, 'codeChallenge', _messages);
    // codeChallengeMethod: String
    Object? codeChallengeMethod = state.string(
      state.read(input, 'codeChallengeMethod', emptyToNull: true),
      path,
      'codeChallengeMethod',
      _messages,
    );
    if (codeChallengeMethod == null || codeChallengeMethod is Undefined)
      state.required(path, 'codeChallengeMethod', _messages);
    // state: String?
    Object? stateValue = state.string(
      state.read(input, 'state', emptyToNull: true),
      path,
      'state',
      _messages,
    );
    // resource: String?
    Object? resource = state.string(
      state.read(input, 'resource', emptyToNull: true),
      path,
      'resource',
      _messages,
    );
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (clientId is String) {
      if (!(clientId.runes.length >= 1 && clientId.runes.length <= 2000)) {
        state.fail(
          path,
          'clientId',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          clientId,
          params: const <String, Object?>{'min': 1, 'max': 2000},
          messages: _messages,
        );
      }
    }
    if (redirectUri is String) {
      if (!(redirectUri.runes.length >= 1 &&
          redirectUri.runes.length <= 2000)) {
        state.fail(
          path,
          'redirectUri',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          redirectUri,
          params: const <String, Object?>{'min': 1, 'max': 2000},
          messages: _messages,
        );
      }
    }
    if (codeChallenge is String) {
      if (!(codeChallenge.runes.length >= 1 &&
          codeChallenge.runes.length <= 2000)) {
        state.fail(
          path,
          'codeChallenge',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          codeChallenge,
          params: const <String, Object?>{'min': 1, 'max': 2000},
          messages: _messages,
        );
      }
    }
    if (codeChallengeMethod is String) {
      if (!(codeChallengeMethod.runes.length >= 1 &&
          codeChallengeMethod.runes.length <= 20)) {
        state.fail(
          path,
          'codeChallengeMethod',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          codeChallengeMethod,
          params: const <String, Object?>{'min': 1, 'max': 20},
          messages: _messages,
        );
      }
    }
    if (stateValue is String) {
      if (!(stateValue.runes.length <= 2000)) {
        state.fail(
          path,
          'state',
          IssueCodes.maxLength,
          DefaultMessages.maxLength,
          stateValue,
          params: const <String, Object?>{'max': 2000},
          messages: _messages,
        );
      }
    }
    if (resource is String) {
      if (!(resource.runes.length <= 2000)) {
        state.fail(
          path,
          'resource',
          IssueCodes.maxLength,
          DefaultMessages.maxLength,
          resource,
          params: const <String, Object?>{'max': 2000},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return ApproveOauth(
      clientId: clientId as String,
      redirectUri: redirectUri as String,
      codeChallenge: codeChallenge as String,
      codeChallengeMethod: codeChallengeMethod as String,
      state: stateValue is Undefined ? null : stateValue as String?,
      resource: resource is Undefined ? null : resource as String?,
    );
  }

  @override
  ApproveOauth fromMap(Map<String, dynamic> map) {
    return ApproveOauth(
      clientId: map['clientId'] as String,
      redirectUri: map['redirectUri'] as String,
      codeChallenge: map['codeChallenge'] as String,
      codeChallengeMethod: map['codeChallengeMethod'] as String,
      state: map['state'] == null ? null : (map['state'] as String),
      resource: map['resource'] == null ? null : (map['resource'] as String),
    );
  }

  @override
  Map<String, dynamic> toMap(ApproveOauth dto) {
    return <String, dynamic>{
      'clientId': dto.clientId,
      'redirectUri': dto.redirectUri,
      'codeChallenge': dto.codeChallenge,
      'codeChallengeMethod': dto.codeChallengeMethod,
      'state': dto.state,
      'resource': dto.resource,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeApproveOauth(object as ApproveOauth, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'ApproveOauth',
      'properties': <String, dynamic>{
        'clientId': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 2000,
        },
        'redirectUri': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 2000,
        },
        'codeChallenge': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 2000,
        },
        'codeChallengeMethod': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 20,
        },
        'state': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'maxLength': 2000,
        },
        'resource': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'maxLength': 2000,
        },
      },
      'required': <dynamic>[
        'clientId',
        'redirectUri',
        'codeChallenge',
        'codeChallengeMethod',
      ],
    };
  }
}

/// Writes the JSON of [ApproveOauth], as `toMap()` gives it.
void $writeApproveOauth(ApproveOauth dto, JsonWriter writer) {
  writer.run(_$ApproveOauthDto._clientIdKey);
  writer.string(dto.clientId);
  writer.run(_$ApproveOauthDto._redirectUriKey);
  writer.string(dto.redirectUri);
  writer.run(_$ApproveOauthDto._codeChallengeKey);
  writer.string(dto.codeChallenge);
  writer.run(_$ApproveOauthDto._codeChallengeMethodKey);
  writer.string(dto.codeChallengeMethod);
  writer.run(_$ApproveOauthDto._stateKey);
  writer.string(dto.state);
  writer.run(_$ApproveOauthDto._resourceKey);
  writer.string(dto.resource);
  writer.run(_$ApproveOauthDto._end);
}

/// The checks, the converter and the JSON Schema of [DenyOauth].
const DtoSchema<DenyOauth> $DenyOauthDto = _$DenyOauthDto();

class _$DenyOauthDto extends DtoSchema<DenyOauth> implements JsonObjectWriter {
  const _$DenyOauthDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _clientIdKey = JsonRun('{"clientId":');
  static final JsonRun _redirectUriKey = JsonRun(',"redirectUri":');
  static final JsonRun _stateKey = JsonRun(',"state":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => DenyOauth;

  @override
  String get name => 'DenyOauth';

  @override
  bool get usesRequiredWhen => false;

  @override
  DenyOauth? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // clientId: String
    Object? clientId = state.string(
      state.read(input, 'clientId', emptyToNull: true),
      path,
      'clientId',
      _messages,
    );
    if (clientId == null || clientId is Undefined)
      state.required(path, 'clientId', _messages);
    // redirectUri: String
    Object? redirectUri = state.string(
      state.read(input, 'redirectUri', emptyToNull: true),
      path,
      'redirectUri',
      _messages,
    );
    if (redirectUri == null || redirectUri is Undefined)
      state.required(path, 'redirectUri', _messages);
    // state: String?
    Object? stateValue = state.string(
      state.read(input, 'state', emptyToNull: true),
      path,
      'state',
      _messages,
    );
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (clientId is String) {
      if (!(clientId.runes.length >= 1 && clientId.runes.length <= 2000)) {
        state.fail(
          path,
          'clientId',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          clientId,
          params: const <String, Object?>{'min': 1, 'max': 2000},
          messages: _messages,
        );
      }
    }
    if (redirectUri is String) {
      if (!(redirectUri.runes.length >= 1 &&
          redirectUri.runes.length <= 2000)) {
        state.fail(
          path,
          'redirectUri',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          redirectUri,
          params: const <String, Object?>{'min': 1, 'max': 2000},
          messages: _messages,
        );
      }
    }
    if (stateValue is String) {
      if (!(stateValue.runes.length <= 2000)) {
        state.fail(
          path,
          'state',
          IssueCodes.maxLength,
          DefaultMessages.maxLength,
          stateValue,
          params: const <String, Object?>{'max': 2000},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return DenyOauth(
      clientId: clientId as String,
      redirectUri: redirectUri as String,
      state: stateValue is Undefined ? null : stateValue as String?,
    );
  }

  @override
  DenyOauth fromMap(Map<String, dynamic> map) {
    return DenyOauth(
      clientId: map['clientId'] as String,
      redirectUri: map['redirectUri'] as String,
      state: map['state'] == null ? null : (map['state'] as String),
    );
  }

  @override
  Map<String, dynamic> toMap(DenyOauth dto) {
    return <String, dynamic>{
      'clientId': dto.clientId,
      'redirectUri': dto.redirectUri,
      'state': dto.state,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeDenyOauth(object as DenyOauth, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'DenyOauth',
      'properties': <String, dynamic>{
        'clientId': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 2000,
        },
        'redirectUri': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 2000,
        },
        'state': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'maxLength': 2000,
        },
      },
      'required': <dynamic>['clientId', 'redirectUri'],
    };
  }
}

/// Writes the JSON of [DenyOauth], as `toMap()` gives it.
void $writeDenyOauth(DenyOauth dto, JsonWriter writer) {
  writer.run(_$DenyOauthDto._clientIdKey);
  writer.string(dto.clientId);
  writer.run(_$DenyOauthDto._redirectUriKey);
  writer.string(dto.redirectUri);
  writer.run(_$DenyOauthDto._stateKey);
  writer.string(dto.state);
  writer.run(_$DenyOauthDto._end);
}
