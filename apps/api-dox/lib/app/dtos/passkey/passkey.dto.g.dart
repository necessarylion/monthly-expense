// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [AddPasskey].
const DtoSchema<AddPasskey> $AddPasskeyDto = _$AddPasskeyDto();

class _$AddPasskeyDto extends DtoSchema<AddPasskey>
    implements JsonObjectWriter, JsonObjectReader {
  const _$AddPasskeyDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'credentialId',
    'clientDataJson',
    'authenticatorData',
    'publicKey',
    'publicKeyAlgorithm',
    'name',
  ]);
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
  AddPasskey? readObject(JsonBodyReader $reader, DtoState state) {
    String? credentialId;
    String? clientDataJson;
    String? authenticatorData;
    String? publicKey;
    int? publicKeyAlgorithm;
    String? name;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x746e656465726322 &&
          $reader.wordAt($p + 8) == 0x203a2264496c6169) {
        $p += 16;
      } else if ($reader.wordAt($p) == 0x746e656465726322 &&
          $reader.wordAt($p + 7) == 0x3a2264496c616974) {
        $p += 15;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        credentialId = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        credentialId = _read0($reader, state);
        $p = $reader.here;
      }
      $last = 1;
      if ($reader.wordAt($p) == 0x746e65696c63222c &&
          $reader.wordAt($p + 8) == 0x6e6f734a61746144 &&
          $reader.wordAt($p + 10) == 0x3a226e6f734a6174) {
        $p += 18;
      } else if ($reader.wordAt($p) == 0x6e65696c6322202c &&
          $reader.wordAt($p + 8) == 0x6f734a6174614474 &&
          $reader.wordAt($p + 12) == 0x203a226e6f734a61) {
        $p += 20;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        clientDataJson = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        clientDataJson = _read1($reader, state);
        $p = $reader.here;
      }
      $last = 2;
      if ($reader.wordAt($p) == 0x6e6568747561222c &&
          $reader.wordAt($p + 8) == 0x44726f7461636974 &&
          $reader.wordAt($p + 13) == 0x3a2261746144726f) {
        $p += 21;
      } else if ($reader.wordAt($p) == 0x656874756122202c &&
          $reader.wordAt($p + 8) == 0x726f74616369746e &&
          $reader.wordAt($p + 15) == 0x203a226174614472) {
        $p += 23;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        authenticatorData = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        authenticatorData = _read2($reader, state);
        $p = $reader.here;
      }
      $last = 3;
      if ($reader.wordAt($p) == 0x63696c627570222c &&
          $reader.wordAt($p + 5) == 0x3a2279654b63696c) {
        $p += 13;
      } else if ($reader.wordAt($p) == 0x696c62757022202c &&
          $reader.wordAt($p + 7) == 0x203a2279654b6369) {
        $p += 15;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        publicKey = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        publicKey = _read3($reader, state);
        $p = $reader.here;
      }
      $last = 4;
      if ($reader.wordAt($p) == 0x63696c627570222c &&
          $reader.wordAt($p + 8) == 0x726f676c4179654b &&
          $reader.wordAt($p + 14) == 0x3a226d687469726f) {
        $p += 22;
      } else if ($reader.wordAt($p) == 0x696c62757022202c &&
          $reader.wordAt($p + 8) == 0x6f676c4179654b63 &&
          $reader.wordAt($p + 16) == 0x203a226d68746972) {
        $p += 24;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          publicKeyAlgorithm = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          publicKeyAlgorithm = _read4($reader, state);
          $p = $reader.here;
        }
      }
      $last = 5;
      if ($reader.wordAt($p) == 0x3a22656d616e222c) {
        $p += 8;
      } else if ($reader.wordAt($p) == 0x22656d616e22202c &&
          $reader.wordAt($p + 2) == 0x203a22656d616e22) {
        $p += 10;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      name = _read5($reader, state);
      $p = $reader.here;
      $last = 6;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make(
        $reader,
        state,
        credentialId,
        clientDataJson,
        authenticatorData,
        publicKey,
        publicKeyAlgorithm,
        name,
      );
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      credentialId,
      clientDataJson,
      authenticatorData,
      publicKey,
      publicKeyAlgorithm,
      name,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static AddPasskey? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    String? credentialId,
    String? clientDataJson,
    String? authenticatorData,
    String? publicKey,
    int? publicKeyAlgorithm,
    String? name,
  ) {
    _$AddPasskeyDraft $o = _$AddPasskeyDraft()
      ..credentialId = credentialId
      ..clientDataJson = clientDataJson
      ..authenticatorData = authenticatorData
      ..publicKey = publicKey
      ..publicKeyAlgorithm = publicKeyAlgorithm
      ..name = name;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x746e656465726322 &&
              $reader.wordAt($p + 7) == 0x3a2264496c616974) {
            int $at = $reader.spaceAt($p + 15);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.credentialId = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 1;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x44746e65696c6322 &&
              $reader.wordAt($p + 8) == 0x226e6f734a617461 &&
              $reader.wordAt($p + 9) == 0x3a226e6f734a6174) {
            int $at = $reader.spaceAt($p + 17);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.clientDataJson = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 2;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 2:
          if ($reader.wordAt($p) == 0x746e656874756122 &&
              $reader.wordAt($p + 8) == 0x6144726f74616369 &&
              $reader.wordAt($p + 12) == 0x3a2261746144726f) {
            int $at = $reader.spaceAt($p + 20);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.authenticatorData = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 3;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 3:
          if ($reader.wordAt($p) == 0x4b63696c62757022 &&
              $reader.wordAt($p + 4) == 0x3a2279654b63696c) {
            int $at = $reader.spaceAt($p + 12);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.publicKey = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 4;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 4:
          if ($reader.wordAt($p) == 0x4b63696c62757022 &&
              $reader.wordAt($p + 8) == 0x69726f676c417965 &&
              $reader.wordAt($p + 13) == 0x3a226d687469726f) {
            int $at = $reader.spaceAt($p + 21);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.publicKeyAlgorithm = $value;
                $p = $reader.to;
                $last = 5;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 5:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22656d616e22) {
            int $at = $reader.spaceAt($p + 7);
            $reader.here = $at;
            $o.name = _read5($reader, state);
            $p = $reader.here;
            $last = 6;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.credentialId = _read0($reader, state);
        case 1:
          $o.clientDataJson = _read1($reader, state);
        case 2:
          $o.authenticatorData = _read2($reader, state);
        case 3:
          $o.publicKey = _read3($reader, state);
        case 4:
          $o.publicKeyAlgorithm = _read4($reader, state);
        case 5:
          $o.name = _read5($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.credentialId,
      $o.clientDataJson,
      $o.authenticatorData,
      $o.publicKey,
      $o.publicKeyAlgorithm,
      $o.name,
    );
  }

  static String _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? credentialId;
    credentialId = state.string(
      $reader.string(),
      path,
      'credentialId',
      _messages,
    );
    if (credentialId == null || credentialId is Undefined) $reader.giveUp();

    return credentialId as String;
  }

  static String _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? clientDataJson;
    clientDataJson = state.string(
      $reader.string(),
      path,
      'clientDataJson',
      _messages,
    );
    if (clientDataJson == null || clientDataJson is Undefined) $reader.giveUp();

    return clientDataJson as String;
  }

  static String _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? authenticatorData;
    authenticatorData = state.string(
      $reader.string(),
      path,
      'authenticatorData',
      _messages,
    );
    if (authenticatorData == null || authenticatorData is Undefined)
      $reader.giveUp();

    return authenticatorData as String;
  }

  static String _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? publicKey;
    publicKey = state.string($reader.string(), path, 'publicKey', _messages);
    if (publicKey == null || publicKey is Undefined) $reader.giveUp();

    return publicKey as String;
  }

  static int _read4(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? publicKeyAlgorithm;
    publicKeyAlgorithm = state.integer(
      $reader.integer(),
      path,
      'publicKeyAlgorithm',
      _messages,
    );
    if (publicKeyAlgorithm == null || publicKeyAlgorithm is Undefined)
      $reader.giveUp();

    return publicKeyAlgorithm as int;
  }

  static String _read5(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? name;
    name = state.string($reader.string(), path, 'name', _messages, trim: true);
    if (name == null || name is Undefined) $reader.giveUp();

    return name as String;
  }

  @pragma('vm:prefer-inline')
  static AddPasskey? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? credentialId,
    Object? clientDataJson,
    Object? authenticatorData,
    Object? publicKey,
    Object? publicKeyAlgorithm,
    Object? name,
  ) {
    const List<Object> path = <Object>[];
    if (credentialId == null) $reader.giveUp();
    if (clientDataJson == null) $reader.giveUp();
    if (authenticatorData == null) $reader.giveUp();
    if (publicKey == null) $reader.giveUp();
    if (publicKeyAlgorithm == null) $reader.giveUp();
    if (name == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x6e6564657263227b);
    writer.word(at + 8, 0x3a2264496c616974);
    writer.word(at + 16, 0x22);
    at += 17;
    at = writer.putText(at, dto.credentialId);
    writer.word(at, 0x6e65696c63222c22);
    writer.word(at + 8, 0x6f734a6174614474);
    writer.word(at + 16, 0x223a226e);
    at += 20;
    at = writer.putText(at, dto.clientDataJson);
    writer.word(at, 0x6568747561222c22);
    writer.word(at + 8, 0x726f74616369746e);
    writer.word(at + 16, 0x223a2261746144);
    at += 23;
    at = writer.putText(at, dto.authenticatorData);
    writer.word(at, 0x696c627570222c22);
    writer.word(at + 8, 0x223a2279654b63);
    at += 15;
    at = writer.putText(at, dto.publicKey);
    writer.word(at, 0x696c627570222c22);
    writer.word(at + 8, 0x6f676c4179654b63);
    writer.word(at + 16, 0x3a226d68746972);
    at += 23;
    at = writer.putInt(at, dto.publicKeyAlgorithm);
    writer.word(at, 0x3a22656d616e222c);
    writer.word(at + 8, 0x22);
    at += 9;
    at = writer.putText(at, dto.name);
    writer.word(at, 0x7d22);
    at += 2;
    writer.end(at);
    return;
  }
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

/// The values of a [AddPasskey] while its JSON is read.
final class _$AddPasskeyDraft {
  String? credentialId;
  String? clientDataJson;
  String? authenticatorData;
  String? publicKey;
  int? publicKeyAlgorithm;
  String? name;
}

/// The checks, the converter and the JSON Schema of [PasskeyLogin].
const DtoSchema<PasskeyLogin> $PasskeyLoginDto = _$PasskeyLoginDto();

class _$PasskeyLoginDto extends DtoSchema<PasskeyLogin>
    implements JsonObjectWriter, JsonObjectReader {
  const _$PasskeyLoginDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'credentialId',
    'clientDataJson',
    'authenticatorData',
    'signature',
  ]);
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
  PasskeyLogin? readObject(JsonBodyReader $reader, DtoState state) {
    String? credentialId;
    String? clientDataJson;
    String? authenticatorData;
    String? signature;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x746e656465726322 &&
          $reader.wordAt($p + 8) == 0x203a2264496c6169) {
        $p += 16;
      } else if ($reader.wordAt($p) == 0x746e656465726322 &&
          $reader.wordAt($p + 7) == 0x3a2264496c616974) {
        $p += 15;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        credentialId = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        credentialId = _read0($reader, state);
        $p = $reader.here;
      }
      $last = 1;
      if ($reader.wordAt($p) == 0x746e65696c63222c &&
          $reader.wordAt($p + 8) == 0x6e6f734a61746144 &&
          $reader.wordAt($p + 10) == 0x3a226e6f734a6174) {
        $p += 18;
      } else if ($reader.wordAt($p) == 0x6e65696c6322202c &&
          $reader.wordAt($p + 8) == 0x6f734a6174614474 &&
          $reader.wordAt($p + 12) == 0x203a226e6f734a61) {
        $p += 20;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        clientDataJson = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        clientDataJson = _read1($reader, state);
        $p = $reader.here;
      }
      $last = 2;
      if ($reader.wordAt($p) == 0x6e6568747561222c &&
          $reader.wordAt($p + 8) == 0x44726f7461636974 &&
          $reader.wordAt($p + 13) == 0x3a2261746144726f) {
        $p += 21;
      } else if ($reader.wordAt($p) == 0x656874756122202c &&
          $reader.wordAt($p + 8) == 0x726f74616369746e &&
          $reader.wordAt($p + 15) == 0x203a226174614472) {
        $p += 23;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        authenticatorData = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        authenticatorData = _read2($reader, state);
        $p = $reader.here;
      }
      $last = 3;
      if ($reader.wordAt($p) == 0x74616e676973222c &&
          $reader.wordAt($p + 5) == 0x3a2265727574616e) {
        $p += 13;
      } else if ($reader.wordAt($p) == 0x616e67697322202c &&
          $reader.wordAt($p + 7) == 0x203a226572757461) {
        $p += 15;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        signature = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        signature = _read3($reader, state);
        $p = $reader.here;
      }
      $last = 4;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make(
        $reader,
        state,
        credentialId,
        clientDataJson,
        authenticatorData,
        signature,
      );
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      credentialId,
      clientDataJson,
      authenticatorData,
      signature,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static PasskeyLogin? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    String? credentialId,
    String? clientDataJson,
    String? authenticatorData,
    String? signature,
  ) {
    _$PasskeyLoginDraft $o = _$PasskeyLoginDraft()
      ..credentialId = credentialId
      ..clientDataJson = clientDataJson
      ..authenticatorData = authenticatorData
      ..signature = signature;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x746e656465726322 &&
              $reader.wordAt($p + 7) == 0x3a2264496c616974) {
            int $at = $reader.spaceAt($p + 15);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.credentialId = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 1;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x44746e65696c6322 &&
              $reader.wordAt($p + 8) == 0x226e6f734a617461 &&
              $reader.wordAt($p + 9) == 0x3a226e6f734a6174) {
            int $at = $reader.spaceAt($p + 17);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.clientDataJson = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 2;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 2:
          if ($reader.wordAt($p) == 0x746e656874756122 &&
              $reader.wordAt($p + 8) == 0x6144726f74616369 &&
              $reader.wordAt($p + 12) == 0x3a2261746144726f) {
            int $at = $reader.spaceAt($p + 20);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.authenticatorData = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 3;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 3:
          if ($reader.wordAt($p) == 0x7574616e67697322 &&
              $reader.wordAt($p + 4) == 0x3a2265727574616e) {
            int $at = $reader.spaceAt($p + 12);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.signature = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 4;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.credentialId = _read0($reader, state);
        case 1:
          $o.clientDataJson = _read1($reader, state);
        case 2:
          $o.authenticatorData = _read2($reader, state);
        case 3:
          $o.signature = _read3($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.credentialId,
      $o.clientDataJson,
      $o.authenticatorData,
      $o.signature,
    );
  }

  static String _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? credentialId;
    credentialId = state.string(
      $reader.string(),
      path,
      'credentialId',
      _messages,
    );
    if (credentialId == null || credentialId is Undefined) $reader.giveUp();

    return credentialId as String;
  }

  static String _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? clientDataJson;
    clientDataJson = state.string(
      $reader.string(),
      path,
      'clientDataJson',
      _messages,
    );
    if (clientDataJson == null || clientDataJson is Undefined) $reader.giveUp();

    return clientDataJson as String;
  }

  static String _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? authenticatorData;
    authenticatorData = state.string(
      $reader.string(),
      path,
      'authenticatorData',
      _messages,
    );
    if (authenticatorData == null || authenticatorData is Undefined)
      $reader.giveUp();

    return authenticatorData as String;
  }

  static String _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? signature;
    signature = state.string($reader.string(), path, 'signature', _messages);
    if (signature == null || signature is Undefined) $reader.giveUp();

    return signature as String;
  }

  @pragma('vm:prefer-inline')
  static PasskeyLogin? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? credentialId,
    Object? clientDataJson,
    Object? authenticatorData,
    Object? signature,
  ) {
    const List<Object> path = <Object>[];
    if (credentialId == null) $reader.giveUp();
    if (clientDataJson == null) $reader.giveUp();
    if (authenticatorData == null) $reader.giveUp();
    if (signature == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x6e6564657263227b);
    writer.word(at + 8, 0x3a2264496c616974);
    writer.word(at + 16, 0x22);
    at += 17;
    at = writer.putText(at, dto.credentialId);
    writer.word(at, 0x6e65696c63222c22);
    writer.word(at + 8, 0x6f734a6174614474);
    writer.word(at + 16, 0x223a226e);
    at += 20;
    at = writer.putText(at, dto.clientDataJson);
    writer.word(at, 0x6568747561222c22);
    writer.word(at + 8, 0x726f74616369746e);
    writer.word(at + 16, 0x223a2261746144);
    at += 23;
    at = writer.putText(at, dto.authenticatorData);
    writer.word(at, 0x616e676973222c22);
    writer.word(at + 8, 0x223a2265727574);
    at += 15;
    at = writer.putText(at, dto.signature);
    writer.word(at, 0x7d22);
    at += 2;
    writer.end(at);
    return;
  }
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

/// The values of a [PasskeyLogin] while its JSON is read.
final class _$PasskeyLoginDraft {
  String? credentialId;
  String? clientDataJson;
  String? authenticatorData;
  String? signature;
}
