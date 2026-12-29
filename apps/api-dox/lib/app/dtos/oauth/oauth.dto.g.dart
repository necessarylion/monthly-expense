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
    implements JsonObjectWriter, JsonObjectReader {
  const _$OauthClientQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'client_id',
    'redirect_uri',
  ]);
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
  OauthClientQuery? readObject(JsonBodyReader $reader, DtoState state) {
    String? clientId;
    String? redirectUri;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x5f746e65696c6322 &&
          $reader.wordAt($p + 5) == 0x203a2264695f746e) {
        $p += 13;
      } else if ($reader.wordAt($p) == 0x5f746e65696c6322 &&
          $reader.wordAt($p + 4) == 0x3a2264695f746e65) {
        $p += 12;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        clientId = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        clientId = _read0($reader, state);
        $p = $reader.here;
      }
      $last = 1;
      if ($reader.wordAt($p) == 0x657269646572222c &&
          $reader.wordAt($p + 8) == 0x3a226972755f7463) {
        $p += 16;
      } else if ($reader.wordAt($p) == 0x726964657222202c &&
          $reader.wordAt($p + 8) == 0x226972755f746365 &&
          $reader.wordAt($p + 10) == 0x203a226972755f74) {
        $p += 18;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        redirectUri = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        redirectUri = _read1($reader, state);
        $p = $reader.here;
      }
      $last = 2;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, clientId, redirectUri);
    }
    return _readRest($reader, state, $last, $p, clientId, redirectUri);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static OauthClientQuery? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    String? clientId,
    String? redirectUri,
  ) {
    _$OauthClientQueryDraft $o = _$OauthClientQueryDraft()
      ..clientId = clientId
      ..redirectUri = redirectUri;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x5f746e65696c6322 &&
              $reader.wordAt($p + 4) == 0x3a2264695f746e65) {
            int $at = $reader.spaceAt($p + 12);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.clientId = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 1;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x6365726964657222 &&
              $reader.wordAt($p + 7) == 0x3a226972755f7463) {
            int $at = $reader.spaceAt($p + 15);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.redirectUri = $reader.textAt($at + 1);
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
          $o.clientId = _read0($reader, state);
        case 1:
          $o.redirectUri = _read1($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.clientId, $o.redirectUri);
  }

  static String _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? clientId;
    clientId = state.string($reader.string(), path, 'client_id', _messages);
    if (clientId == null || clientId is Undefined) $reader.giveUp();

    return clientId as String;
  }

  static String _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? redirectUri;
    redirectUri = state.string(
      $reader.string(),
      path,
      'redirect_uri',
      _messages,
    );
    if (redirectUri == null || redirectUri is Undefined) $reader.giveUp();

    return redirectUri as String;
  }

  @pragma('vm:prefer-inline')
  static OauthClientQuery? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? clientId,
    Object? redirectUri,
  ) {
    const List<Object> path = <Object>[];
    if (clientId == null) $reader.giveUp();
    if (redirectUri == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x746e65696c63227b);
    writer.word(at + 8, 0x223a2264695f);
    at += 14;
    at = writer.putText(at, dto.clientId);
    writer.word(at, 0x7269646572222c22);
    writer.word(at + 8, 0x226972755f746365);
    writer.word(at + 16, 0x223a);
    at += 18;
    at = writer.putText(at, dto.redirectUri);
    writer.word(at, 0x7d22);
    at += 2;
    writer.end(at);
    return;
  }
  writer.run(_$OauthClientQueryDto._clientIdKey);
  writer.string(dto.clientId);
  writer.run(_$OauthClientQueryDto._redirectUriKey);
  writer.string(dto.redirectUri);
  writer.run(_$OauthClientQueryDto._end);
}

/// The values of a [OauthClientQuery] while its JSON is read.
final class _$OauthClientQueryDraft {
  String? clientId;
  String? redirectUri;
}

/// The checks, the converter and the JSON Schema of [ApproveOauth].
const DtoSchema<ApproveOauth> $ApproveOauthDto = _$ApproveOauthDto();

class _$ApproveOauthDto extends DtoSchema<ApproveOauth>
    implements JsonObjectWriter, JsonObjectReader {
  const _$ApproveOauthDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'clientId',
    'redirectUri',
    'codeChallenge',
    'codeChallengeMethod',
    'state',
    'resource',
  ]);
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
  ApproveOauth? readObject(JsonBodyReader $reader, DtoState state) {
    String? clientId;
    String? redirectUri;
    String? codeChallenge;
    String? codeChallengeMethod;
    Object? stateValue = undefined;
    Object? resource = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x49746e65696c6322 &&
          $reader.wordAt($p + 4) == 0x203a226449746e65) {
        $p += 12;
      } else if ($reader.wordAt($p) == 0x49746e65696c6322 &&
          $reader.wordAt($p + 3) == 0x3a226449746e6569) {
        $p += 11;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        clientId = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        clientId = _read0($reader, state);
        $p = $reader.here;
      }
      $last = 1;
      if ($reader.wordAt($p) == 0x657269646572222c &&
          $reader.wordAt($p + 7) == 0x3a22697255746365) {
        $p += 15;
      } else if ($reader.wordAt($p) == 0x726964657222202c &&
          $reader.wordAt($p + 8) == 0x3a22697255746365 &&
          $reader.wordAt($p + 9) == 0x203a226972557463) {
        $p += 17;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        redirectUri = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        redirectUri = _read1($reader, state);
        $p = $reader.here;
      }
      $last = 2;
      if ($reader.wordAt($p) == 0x684365646f63222c &&
          $reader.wordAt($p + 8) == 0x2265676e656c6c61 &&
          $reader.wordAt($p + 9) == 0x3a2265676e656c6c) {
        $p += 17;
      } else if ($reader.wordAt($p) == 0x4365646f6322202c &&
          $reader.wordAt($p + 8) == 0x65676e656c6c6168 &&
          $reader.wordAt($p + 11) == 0x203a2265676e656c) {
        $p += 19;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        codeChallenge = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        codeChallenge = _read2($reader, state);
        $p = $reader.here;
      }
      $last = 3;
      if ($reader.wordAt($p) == 0x684365646f63222c &&
          $reader.wordAt($p + 8) == 0x4d65676e656c6c61 &&
          $reader.wordAt($p + 15) == 0x3a22646f6874654d) {
        $p += 23;
      } else if ($reader.wordAt($p) == 0x4365646f6322202c &&
          $reader.wordAt($p + 8) == 0x65676e656c6c6168 &&
          $reader.wordAt($p + 16) == 0x3a22646f6874654d &&
          $reader.wordAt($p + 17) == 0x203a22646f687465) {
        $p += 25;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        codeChallengeMethod = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        codeChallengeMethod = _read3($reader, state);
        $p = $reader.here;
      }
      $last = 4;
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x226574617473222c &&
            $reader.wordAt($p + 1) == 0x3a22657461747322) {
          $p += 9;
        } else if ($reader.wordAt($p) == 0x657461747322202c &&
            $reader.wordAt($p + 3) == 0x203a226574617473) {
          $p += 11;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            stateValue = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            stateValue = _read4($reader, state);
            $p = $reader.here;
          }
          $last = 5;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x72756f736572222c &&
            $reader.wordAt($p + 4) == 0x3a22656372756f73) {
          $p += 12;
        } else if ($reader.wordAt($p) == 0x756f73657222202c &&
            $reader.wordAt($p + 6) == 0x203a22656372756f) {
          $p += 14;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            resource = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            resource = _read5($reader, state);
            $p = $reader.here;
          }
          $last = 6;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make(
        $reader,
        state,
        clientId,
        redirectUri,
        codeChallenge,
        codeChallengeMethod,
        stateValue,
        resource,
      );
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      clientId,
      redirectUri,
      codeChallenge,
      codeChallengeMethod,
      stateValue,
      resource,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static ApproveOauth? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    String? clientId,
    String? redirectUri,
    String? codeChallenge,
    String? codeChallengeMethod,
    Object? stateValue,
    Object? resource,
  ) {
    _$ApproveOauthDraft $o = _$ApproveOauthDraft()
      ..clientId = clientId
      ..redirectUri = redirectUri
      ..codeChallenge = codeChallenge
      ..codeChallengeMethod = codeChallengeMethod
      ..stateValue = stateValue
      ..resource = resource;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x49746e65696c6322 &&
              $reader.wordAt($p + 3) == 0x3a226449746e6569) {
            int $at = $reader.spaceAt($p + 11);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.clientId = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 1;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x6365726964657222 &&
              $reader.wordAt($p + 6) == 0x3a22697255746365) {
            int $at = $reader.spaceAt($p + 14);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.redirectUri = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 2;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 2:
          if ($reader.wordAt($p) == 0x61684365646f6322 &&
              $reader.wordAt($p + 8) == 0x3a2265676e656c6c) {
            int $at = $reader.spaceAt($p + 16);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.codeChallenge = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 3;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 3:
          if ($reader.wordAt($p) == 0x61684365646f6322 &&
              $reader.wordAt($p + 8) == 0x654d65676e656c6c &&
              $reader.wordAt($p + 14) == 0x3a22646f6874654d) {
            int $at = $reader.spaceAt($p + 22);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.codeChallengeMethod = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 4;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 4:
          if ($reader.wordAt($p) == 0x3a22657461747322) {
            int $at = $reader.spaceAt($p + 8);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.stateValue = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 5;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.stateValue = _read4($reader, state);
              $p = $reader.here;
              $last = 5;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 5:
          if ($reader.wordAt($p) == 0x6372756f73657222 &&
              $reader.wordAt($p + 3) == 0x3a22656372756f73) {
            int $at = $reader.spaceAt($p + 11);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.resource = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 6;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.resource = _read5($reader, state);
              $p = $reader.here;
              $last = 6;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.clientId = _read0($reader, state);
        case 1:
          $o.redirectUri = _read1($reader, state);
        case 2:
          $o.codeChallenge = _read2($reader, state);
        case 3:
          $o.codeChallengeMethod = _read3($reader, state);
        case 4:
          $o.stateValue = _read4($reader, state);
        case 5:
          $o.resource = _read5($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.clientId,
      $o.redirectUri,
      $o.codeChallenge,
      $o.codeChallengeMethod,
      $o.stateValue,
      $o.resource,
    );
  }

  static String _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? clientId;
    clientId = state.string($reader.filled(), path, 'clientId', _messages);
    if (clientId == null || clientId is Undefined) $reader.giveUp();

    return clientId as String;
  }

  static String _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? redirectUri;
    redirectUri = state.string(
      $reader.filled(),
      path,
      'redirectUri',
      _messages,
    );
    if (redirectUri == null || redirectUri is Undefined) $reader.giveUp();

    return redirectUri as String;
  }

  static String _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? codeChallenge;
    codeChallenge = state.string(
      $reader.filled(),
      path,
      'codeChallenge',
      _messages,
    );
    if (codeChallenge == null || codeChallenge is Undefined) $reader.giveUp();

    return codeChallenge as String;
  }

  static String _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? codeChallengeMethod;
    codeChallengeMethod = state.string(
      $reader.filled(),
      path,
      'codeChallengeMethod',
      _messages,
    );
    if (codeChallengeMethod == null || codeChallengeMethod is Undefined)
      $reader.giveUp();

    return codeChallengeMethod as String;
  }

  static Object? _read4(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? stateValue;
    stateValue = state.string($reader.filled(), path, 'state', _messages);

    return stateValue;
  }

  static Object? _read5(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? resource;
    resource = state.string($reader.filled(), path, 'resource', _messages);

    return resource;
  }

  @pragma('vm:prefer-inline')
  static ApproveOauth? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? clientId,
    Object? redirectUri,
    Object? codeChallenge,
    Object? codeChallengeMethod,
    Object? stateValue,
    Object? resource,
  ) {
    const List<Object> path = <Object>[];
    if (clientId == null) $reader.giveUp();
    if (redirectUri == null) $reader.giveUp();
    if (codeChallenge == null) $reader.giveUp();
    if (codeChallengeMethod == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x746e65696c63227b);
    writer.word(at + 8, 0x223a226449);
    at += 13;
    at = writer.putText(at, dto.clientId);
    writer.word(at, 0x7269646572222c22);
    writer.word(at + 8, 0x3a22697255746365);
    writer.word(at + 16, 0x22);
    at += 17;
    at = writer.putText(at, dto.redirectUri);
    writer.word(at, 0x4365646f63222c22);
    writer.word(at + 8, 0x65676e656c6c6168);
    writer.word(at + 16, 0x223a22);
    at += 19;
    at = writer.putText(at, dto.codeChallenge);
    writer.word(at, 0x4365646f63222c22);
    writer.word(at + 8, 0x65676e656c6c6168);
    writer.word(at + 16, 0x3a22646f6874654d);
    writer.word(at + 24, 0x22);
    at += 25;
    at = writer.putText(at, dto.codeChallengeMethod);
    writer.word(at, 0x6574617473222c22);
    writer.word(at + 8, 0x3a22);
    at += 10;
    writer.end(at);
    writer.string(dto.state);
    at = writer.begin();
    writer.word(at, 0x72756f736572222c);
    writer.word(at + 8, 0x3a226563);
    at += 12;
    writer.end(at);
    writer.string(dto.resource);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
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

/// The values of a [ApproveOauth] while its JSON is read.
final class _$ApproveOauthDraft {
  String? clientId;
  String? redirectUri;
  String? codeChallenge;
  String? codeChallengeMethod;
  Object? stateValue = undefined;
  Object? resource = undefined;
}

/// The checks, the converter and the JSON Schema of [DenyOauth].
const DtoSchema<DenyOauth> $DenyOauthDto = _$DenyOauthDto();

class _$DenyOauthDto extends DtoSchema<DenyOauth>
    implements JsonObjectWriter, JsonObjectReader {
  const _$DenyOauthDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'clientId',
    'redirectUri',
    'state',
  ]);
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
  DenyOauth? readObject(JsonBodyReader $reader, DtoState state) {
    String? clientId;
    String? redirectUri;
    Object? stateValue = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x49746e65696c6322 &&
          $reader.wordAt($p + 4) == 0x203a226449746e65) {
        $p += 12;
      } else if ($reader.wordAt($p) == 0x49746e65696c6322 &&
          $reader.wordAt($p + 3) == 0x3a226449746e6569) {
        $p += 11;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        clientId = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        clientId = _read0($reader, state);
        $p = $reader.here;
      }
      $last = 1;
      if ($reader.wordAt($p) == 0x657269646572222c &&
          $reader.wordAt($p + 7) == 0x3a22697255746365) {
        $p += 15;
      } else if ($reader.wordAt($p) == 0x726964657222202c &&
          $reader.wordAt($p + 8) == 0x3a22697255746365 &&
          $reader.wordAt($p + 9) == 0x203a226972557463) {
        $p += 17;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        redirectUri = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        redirectUri = _read1($reader, state);
        $p = $reader.here;
      }
      $last = 2;
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x226574617473222c &&
            $reader.wordAt($p + 1) == 0x3a22657461747322) {
          $p += 9;
        } else if ($reader.wordAt($p) == 0x657461747322202c &&
            $reader.wordAt($p + 3) == 0x203a226574617473) {
          $p += 11;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            stateValue = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            stateValue = _read2($reader, state);
            $p = $reader.here;
          }
          $last = 3;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, clientId, redirectUri, stateValue);
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      clientId,
      redirectUri,
      stateValue,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static DenyOauth? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    String? clientId,
    String? redirectUri,
    Object? stateValue,
  ) {
    _$DenyOauthDraft $o = _$DenyOauthDraft()
      ..clientId = clientId
      ..redirectUri = redirectUri
      ..stateValue = stateValue;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x49746e65696c6322 &&
              $reader.wordAt($p + 3) == 0x3a226449746e6569) {
            int $at = $reader.spaceAt($p + 11);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.clientId = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 1;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x6365726964657222 &&
              $reader.wordAt($p + 6) == 0x3a22697255746365) {
            int $at = $reader.spaceAt($p + 14);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.redirectUri = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 2;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 2:
          if ($reader.wordAt($p) == 0x3a22657461747322) {
            int $at = $reader.spaceAt($p + 8);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.stateValue = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 3;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.stateValue = _read2($reader, state);
              $p = $reader.here;
              $last = 3;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.clientId = _read0($reader, state);
        case 1:
          $o.redirectUri = _read1($reader, state);
        case 2:
          $o.stateValue = _read2($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.clientId, $o.redirectUri, $o.stateValue);
  }

  static String _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? clientId;
    clientId = state.string($reader.filled(), path, 'clientId', _messages);
    if (clientId == null || clientId is Undefined) $reader.giveUp();

    return clientId as String;
  }

  static String _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? redirectUri;
    redirectUri = state.string(
      $reader.filled(),
      path,
      'redirectUri',
      _messages,
    );
    if (redirectUri == null || redirectUri is Undefined) $reader.giveUp();

    return redirectUri as String;
  }

  static Object? _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? stateValue;
    stateValue = state.string($reader.filled(), path, 'state', _messages);

    return stateValue;
  }

  @pragma('vm:prefer-inline')
  static DenyOauth? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? clientId,
    Object? redirectUri,
    Object? stateValue,
  ) {
    const List<Object> path = <Object>[];
    if (clientId == null) $reader.giveUp();
    if (redirectUri == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x746e65696c63227b);
    writer.word(at + 8, 0x223a226449);
    at += 13;
    at = writer.putText(at, dto.clientId);
    writer.word(at, 0x7269646572222c22);
    writer.word(at + 8, 0x3a22697255746365);
    writer.word(at + 16, 0x22);
    at += 17;
    at = writer.putText(at, dto.redirectUri);
    writer.word(at, 0x6574617473222c22);
    writer.word(at + 8, 0x3a22);
    at += 10;
    writer.end(at);
    writer.string(dto.state);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$DenyOauthDto._clientIdKey);
  writer.string(dto.clientId);
  writer.run(_$DenyOauthDto._redirectUriKey);
  writer.string(dto.redirectUri);
  writer.run(_$DenyOauthDto._stateKey);
  writer.string(dto.state);
  writer.run(_$DenyOauthDto._end);
}

/// The values of a [DenyOauth] while its JSON is read.
final class _$DenyOauthDraft {
  String? clientId;
  String? redirectUri;
  Object? stateValue = undefined;
}
