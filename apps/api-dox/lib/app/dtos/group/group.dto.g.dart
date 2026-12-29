// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CreateGroup].
const DtoSchema<CreateGroup> $CreateGroupDto = _$CreateGroupDto();

class _$CreateGroupDto extends DtoSchema<CreateGroup>
    implements JsonObjectWriter, JsonObjectReader {
  const _$CreateGroupDto();

  static const Map<String, String> _messages = <String, String>{};

  static final RegExp _r0 = RegExp('^(?:[A-Z]{3})\$');
  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'name',
    'currency',
    'kind',
    'tripStart',
    'tripDays',
  ]);
  static final JsonRun _nameKey = JsonRun('{"name":');
  static final JsonRun _currencyKey = JsonRun(',"currency":');
  static final JsonRun _kindKey = JsonRun(',"kind":');
  static final JsonRun _tripStartKey = JsonRun(',"tripStart":');
  static final JsonRun _tripDaysKey = JsonRun(',"tripDays":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => CreateGroup;

  @override
  String get name => 'CreateGroup';

  @override
  bool get usesRequiredWhen => false;

  @override
  CreateGroup? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // name: String
    Object? name = state.string(
      state.read(input, 'name', emptyToNull: true),
      path,
      'name',
      _messages,
      trim: true,
    );
    if (name == null || name is Undefined)
      state.required(path, 'name', _messages);
    // currency: String?
    Object? currency = state.string(
      state.read(input, 'currency', emptyToNull: true),
      path,
      'currency',
      _messages,
      trim: true,
      textCase: 2,
    );
    // kind: String?
    Object? kind = state.string(
      state.read(input, 'kind', emptyToNull: true),
      path,
      'kind',
      _messages,
    );
    // tripStart: String?
    Object? tripStart = state.string(
      state.read(input, 'tripStart', emptyToNull: true),
      path,
      'tripStart',
      _messages,
    );
    // tripDays: int?
    Object? tripDays = state.integer(
      state.read(input, 'tripDays', emptyToNull: true),
      path,
      'tripDays',
      _messages,
    );
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (name is String) {
      if (!(name.runes.length >= 1 && name.runes.length <= 80)) {
        state.fail(
          path,
          'name',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          name,
          params: const <String, Object?>{'min': 1, 'max': 80},
          messages: _messages,
        );
      }
    }
    if (currency is String) {
      if (!(_r0.hasMatch(currency))) {
        state.fail(
          path,
          'currency',
          IssueCodes.regex,
          DefaultMessages.regex,
          currency,
          message: 'Expected a 3-letter currency code',
          messages: _messages,
        );
      }
    }
    if (kind is String) {
      if (!(const <String>{'monthly', 'trip'}.contains(kind))) {
        state.fail(
          path,
          'kind',
          IssueCodes.inList,
          DefaultMessages.inList,
          kind,
          params: const <String, Object?>{'values': 'monthly, and trip'},
          messages: _messages,
        );
      }
    }
    if (tripStart is String) {
      if (!(const DateFormatted('Y-m-d')
          .check(tripStart, state.context(path, 'tripStart', tripStart)))) {
        state.failRule(
          const DateFormatted('Y-m-d'),
          path,
          'tripStart',
          tripStart,
          _messages,
        );
      }
    }
    if (tripDays is int) {
      if (!(tripDays >= 1)) {
        state.fail(
          path,
          'tripDays',
          IssueCodes.min,
          DefaultMessages.min,
          tripDays,
          params: const <String, Object?>{'min': 1},
          messages: _messages,
        );
      } else if (!(tripDays <= 366)) {
        state.fail(
          path,
          'tripDays',
          IssueCodes.max,
          DefaultMessages.max,
          tripDays,
          params: const <String, Object?>{'max': 366},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return CreateGroup(
      name: name as String,
      currency: currency is Undefined ? null : currency as String?,
      kind: kind is Undefined ? null : kind as String?,
      tripStart: tripStart is Undefined ? null : tripStart as String?,
      tripDays: tripDays is Undefined ? null : tripDays as int?,
    );
  }

  @override
  CreateGroup? readObject(JsonBodyReader $reader, DtoState state) {
    String? name;
    Object? currency = undefined;
    Object? kind = undefined;
    Object? tripStart = undefined;
    Object? tripDays = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x203a22656d616e22) {
        $p += 8;
      } else if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22656d616e22) {
        $p += 7;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      name = _read0($reader, state);
      $p = $reader.here;
      $last = 1;
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x6e6572727563222c &&
            $reader.wordAt($p + 4) == 0x3a2279636e657272) {
          $p += 12;
        } else if ($reader.wordAt($p) == 0x657272756322202c &&
            $reader.wordAt($p + 6) == 0x203a2279636e6572) {
          $p += 14;
        }
        if ($p != $key) {
          $reader.here = $p;
          currency = _read1($reader, state);
          $p = $reader.here;
          $last = 2;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x3a22646e696b222c) {
          $p += 8;
        } else if ($reader.wordAt($p) == 0x22646e696b22202c &&
            $reader.wordAt($p + 2) == 0x203a22646e696b22) {
          $p += 10;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            kind = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            kind = _read2($reader, state);
            $p = $reader.here;
          }
          $last = 3;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x745370697274222c &&
            $reader.wordAt($p + 5) == 0x3a22747261745370) {
          $p += 13;
        } else if ($reader.wordAt($p) == 0x537069727422202c &&
            $reader.wordAt($p + 7) == 0x203a227472617453) {
          $p += 15;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            tripStart = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            tripStart = _read3($reader, state);
            $p = $reader.here;
          }
          $last = 4;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x614470697274222c &&
            $reader.wordAt($p + 4) == 0x3a22737961447069) {
          $p += 12;
        } else if ($reader.wordAt($p) == 0x447069727422202c &&
            $reader.wordAt($p + 6) == 0x203a227379614470) {
          $p += 14;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              tripDays = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              tripDays = _read4($reader, state);
              $p = $reader.here;
            }
          }
          $last = 5;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, name, currency, kind, tripStart, tripDays);
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      name,
      currency,
      kind,
      tripStart,
      tripDays,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static CreateGroup? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    String? name,
    Object? currency,
    Object? kind,
    Object? tripStart,
    Object? tripDays,
  ) {
    _$CreateGroupDraft $o = _$CreateGroupDraft()
      ..name = name
      ..currency = currency
      ..kind = kind
      ..tripStart = tripStart
      ..tripDays = tripDays;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22656d616e22) {
            int $at = $reader.spaceAt($p + 7);
            $reader.here = $at;
            $o.name = _read0($reader, state);
            $p = $reader.here;
            $last = 1;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 1:
          if ($reader.wordAt($p) == 0x636e657272756322 &&
              $reader.wordAt($p + 3) == 0x3a2279636e657272) {
            int $at = $reader.spaceAt($p + 11);
            $reader.here = $at;
            $o.currency = _read1($reader, state);
            $p = $reader.here;
            $last = 2;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 2:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22646e696b22) {
            int $at = $reader.spaceAt($p + 7);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.kind = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 3;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.kind = _read2($reader, state);
              $p = $reader.here;
              $last = 3;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 3:
          if ($reader.wordAt($p) == 0x6174537069727422 &&
              $reader.wordAt($p + 4) == 0x3a22747261745370) {
            int $at = $reader.spaceAt($p + 12);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.tripStart = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 4;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.tripStart = _read3($reader, state);
              $p = $reader.here;
              $last = 4;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 4:
          if ($reader.wordAt($p) == 0x7961447069727422 &&
              $reader.wordAt($p + 3) == 0x3a22737961447069) {
            int $at = $reader.spaceAt($p + 11);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.tripDays = $value;
                $p = $reader.to;
                $last = 5;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.tripDays = _read4($reader, state);
                $p = $reader.here;
                $last = 5;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.name = _read0($reader, state);
        case 1:
          $o.currency = _read1($reader, state);
        case 2:
          $o.kind = _read2($reader, state);
        case 3:
          $o.tripStart = _read3($reader, state);
        case 4:
          $o.tripDays = _read4($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.name,
      $o.currency,
      $o.kind,
      $o.tripStart,
      $o.tripDays,
    );
  }

  static String _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? name;
    name = state.string($reader.filled(), path, 'name', _messages, trim: true);
    if (name == null || name is Undefined) $reader.giveUp();

    return name as String;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? currency;
    currency = state.string(
      $reader.filled(),
      path,
      'currency',
      _messages,
      trim: true,
      textCase: 2,
    );

    return currency;
  }

  static Object? _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? kind;
    kind = state.string($reader.filled(), path, 'kind', _messages);

    return kind;
  }

  static Object? _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? tripStart;
    tripStart = state.string($reader.filled(), path, 'tripStart', _messages);

    return tripStart;
  }

  static Object? _read4(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? tripDays;
    tripDays = state.integer($reader.integer(), path, 'tripDays', _messages);

    return tripDays;
  }

  @pragma('vm:prefer-inline')
  static CreateGroup? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? name,
    Object? currency,
    Object? kind,
    Object? tripStart,
    Object? tripDays,
  ) {
    const List<Object> path = <Object>[];
    if (name == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
    if (name is String) {
      if (!(name.runes.length >= 1 && name.runes.length <= 80)) {
        state.fail(
          path,
          'name',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          name,
          params: const <String, Object?>{'min': 1, 'max': 80},
          messages: _messages,
        );
      }
    }
    if (currency is String) {
      if (!(_r0.hasMatch(currency))) {
        state.fail(
          path,
          'currency',
          IssueCodes.regex,
          DefaultMessages.regex,
          currency,
          message: 'Expected a 3-letter currency code',
          messages: _messages,
        );
      }
    }
    if (kind is String) {
      if (!(const <String>{'monthly', 'trip'}.contains(kind))) {
        state.fail(
          path,
          'kind',
          IssueCodes.inList,
          DefaultMessages.inList,
          kind,
          params: const <String, Object?>{'values': 'monthly, and trip'},
          messages: _messages,
        );
      }
    }
    if (tripStart is String) {
      if (!(const DateFormatted('Y-m-d')
          .check(tripStart, state.context(path, 'tripStart', tripStart)))) {
        state.failRule(
          const DateFormatted('Y-m-d'),
          path,
          'tripStart',
          tripStart,
          _messages,
        );
      }
    }
    if (tripDays is int) {
      if (!(tripDays >= 1)) {
        state.fail(
          path,
          'tripDays',
          IssueCodes.min,
          DefaultMessages.min,
          tripDays,
          params: const <String, Object?>{'min': 1},
          messages: _messages,
        );
      } else if (!(tripDays <= 366)) {
        state.fail(
          path,
          'tripDays',
          IssueCodes.max,
          DefaultMessages.max,
          tripDays,
          params: const <String, Object?>{'max': 366},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return CreateGroup(
      name: name as String,
      currency: currency is Undefined ? null : currency as String?,
      kind: kind is Undefined ? null : kind as String?,
      tripStart: tripStart is Undefined ? null : tripStart as String?,
      tripDays: tripDays is Undefined ? null : tripDays as int?,
    );
  }

  @override
  CreateGroup fromMap(Map<String, dynamic> map) {
    return CreateGroup(
      name: map['name'] as String,
      currency: map['currency'] == null ? null : (map['currency'] as String),
      kind: map['kind'] == null ? null : (map['kind'] as String),
      tripStart: map['tripStart'] == null ? null : (map['tripStart'] as String),
      tripDays: map['tripDays'] == null
          ? null
          : ((map['tripDays'] as num).toInt()),
    );
  }

  @override
  Map<String, dynamic> toMap(CreateGroup dto) {
    return <String, dynamic>{
      'name': dto.name,
      'currency': dto.currency,
      'kind': dto.kind,
      'tripStart': dto.tripStart,
      'tripDays': dto.tripDays,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeCreateGroup(object as CreateGroup, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'CreateGroup',
      'properties': <String, dynamic>{
        'name': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 80,
          'description': 'Group name, e.g. "Family".',
        },
        'currency': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'pattern': '^(?:[A-Z]{3})\$',
          'description':
              '3-letter currency code, e.g. "THB" or "USD". Defaults to THB.',
        },
        'kind': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'enum': <dynamic>['monthly', 'trip'],
          'description': '"monthly" (budget and totals per month) or "trip" (one budget, no months: every expense counts, for a one-time event).',
        },
        'tripStart': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'description':
              'Trip only: the first day, YYYY-MM-DD. Defaults to today.',
        },
        'tripDays': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'minimum': 1,
          'maximum': 366,
          'description': 'Trip only: how many days the trip lasts.',
        },
      },
      'required': <dynamic>['name'],
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'tripStart',
    ], const DateFormatted('Y-m-d').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [CreateGroup], as `toMap()` gives it.
void $writeCreateGroup(CreateGroup dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a22656d616e227b);
    writer.word(at + 8, 0x22);
    at += 9;
    at = writer.putText(at, dto.name);
    writer.word(at, 0x6572727563222c22);
    writer.word(at + 8, 0x3a2279636e);
    at += 13;
    writer.end(at);
    writer.string(dto.currency);
    at = writer.begin();
    writer.word(at, 0x3a22646e696b222c);
    at += 8;
    writer.end(at);
    writer.string(dto.kind);
    at = writer.begin();
    writer.word(at, 0x745370697274222c);
    writer.word(at + 8, 0x3a22747261);
    at += 13;
    writer.end(at);
    writer.string(dto.tripStart);
    at = writer.begin();
    writer.word(at, 0x614470697274222c);
    writer.word(at + 8, 0x3a227379);
    at += 12;
    writer.end(at);
    writer.integer(dto.tripDays);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$CreateGroupDto._nameKey);
  writer.string(dto.name);
  writer.run(_$CreateGroupDto._currencyKey);
  writer.string(dto.currency);
  writer.run(_$CreateGroupDto._kindKey);
  writer.string(dto.kind);
  writer.run(_$CreateGroupDto._tripStartKey);
  writer.string(dto.tripStart);
  writer.run(_$CreateGroupDto._tripDaysKey);
  writer.integer(dto.tripDays);
  writer.run(_$CreateGroupDto._end);
}

/// The values of a [CreateGroup] while its JSON is read.
final class _$CreateGroupDraft {
  String? name;
  Object? currency = undefined;
  Object? kind = undefined;
  Object? tripStart = undefined;
  Object? tripDays = undefined;
}

/// The checks, the converter and the JSON Schema of [UpdateGroup].
const DtoSchema<UpdateGroup> $UpdateGroupDto = _$UpdateGroupDto();

class _$UpdateGroupDto extends DtoSchema<UpdateGroup>
    implements JsonObjectWriter, JsonObjectReader {
  const _$UpdateGroupDto();

  static const Map<String, String> _messages = <String, String>{};

  static final RegExp _r0 = RegExp('^(?:[A-Z]{3})\$');
  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'groupId',
    'name',
    'currency',
    'splitEnabled',
    'kind',
    'tripStart',
    'tripDays',
  ]);
  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _nameKey = JsonRun(',"name":');
  static final JsonRun _currencyKey = JsonRun(',"currency":');
  static final JsonRun _splitEnabledKey = JsonRun(',"splitEnabled":');
  static final JsonRun _kindKey = JsonRun(',"kind":');
  static final JsonRun _tripStartKey = JsonRun(',"tripStart":');
  static final JsonRun _tripDaysKey = JsonRun(',"tripDays":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => UpdateGroup;

  @override
  String get name => 'UpdateGroup';

  @override
  bool get usesRequiredWhen => false;

  @override
  UpdateGroup? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // groupId: int?
    Object? groupId = state.integer(
      state.read(input, 'groupId', emptyToNull: true),
      path,
      'groupId',
      _messages,
    );
    // name: String?
    Object? name = state.string(
      state.read(input, 'name', emptyToNull: true),
      path,
      'name',
      _messages,
      trim: true,
    );
    // currency: String?
    Object? currency = state.string(
      state.read(input, 'currency', emptyToNull: true),
      path,
      'currency',
      _messages,
      trim: true,
      textCase: 2,
    );
    // splitEnabled: bool?
    Object? splitEnabled = state.boolean(
      state.read(input, 'splitEnabled', emptyToNull: true),
      path,
      'splitEnabled',
      _messages,
    );
    // kind: String?
    Object? kind = state.string(
      state.read(input, 'kind', emptyToNull: true),
      path,
      'kind',
      _messages,
    );
    // tripStart: String?
    Object? tripStart = state.string(
      state.read(input, 'tripStart', emptyToNull: true),
      path,
      'tripStart',
      _messages,
    );
    // tripDays: int?
    Object? tripDays = state.integer(
      state.read(input, 'tripDays', emptyToNull: true),
      path,
      'tripDays',
      _messages,
    );
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (groupId is int) {
      if (!(groupId > 0)) {
        state.fail(
          path,
          'groupId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          groupId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (name is String) {
      if (!(name.runes.length >= 1 && name.runes.length <= 80)) {
        state.fail(
          path,
          'name',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          name,
          params: const <String, Object?>{'min': 1, 'max': 80},
          messages: _messages,
        );
      }
    }
    if (currency is String) {
      if (!(_r0.hasMatch(currency))) {
        state.fail(
          path,
          'currency',
          IssueCodes.regex,
          DefaultMessages.regex,
          currency,
          message: 'Expected a 3-letter currency code',
          messages: _messages,
        );
      }
    }
    if (kind is String) {
      if (!(const <String>{'monthly', 'trip'}.contains(kind))) {
        state.fail(
          path,
          'kind',
          IssueCodes.inList,
          DefaultMessages.inList,
          kind,
          params: const <String, Object?>{'values': 'monthly, and trip'},
          messages: _messages,
        );
      }
    }
    if (tripStart is String) {
      if (!(const DateFormatted('Y-m-d')
          .check(tripStart, state.context(path, 'tripStart', tripStart)))) {
        state.failRule(
          const DateFormatted('Y-m-d'),
          path,
          'tripStart',
          tripStart,
          _messages,
        );
      }
    }
    if (tripDays is int) {
      if (!(tripDays >= 1)) {
        state.fail(
          path,
          'tripDays',
          IssueCodes.min,
          DefaultMessages.min,
          tripDays,
          params: const <String, Object?>{'min': 1},
          messages: _messages,
        );
      } else if (!(tripDays <= 366)) {
        state.fail(
          path,
          'tripDays',
          IssueCodes.max,
          DefaultMessages.max,
          tripDays,
          params: const <String, Object?>{'max': 366},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return UpdateGroup(
      groupId: groupId is Undefined ? null : groupId as int?,
      name: name is Undefined ? null : name as String?,
      currency: currency is Undefined ? null : currency as String?,
      splitEnabled: splitEnabled is Undefined ? null : splitEnabled as bool?,
      kind: kind is Undefined ? null : kind as String?,
      tripStart: tripStart is Undefined ? null : tripStart as String?,
      tripDays: tripDays is Undefined ? null : tripDays as int?,
    );
  }

  @override
  UpdateGroup? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
    Object? name = undefined;
    Object? currency = undefined;
    Object? splitEnabled = undefined;
    Object? kind = undefined;
    Object? tripStart = undefined;
    Object? tripDays = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 3) == 0x203a22644970756f) {
          $p += 11;
        } else if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 2) == 0x3a22644970756f72) {
          $p += 10;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              groupId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              groupId = _read0($reader, state);
              $p = $reader.here;
            }
          }
          $last = 1;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x3a22656d616e222c) {
          $p += 8;
        } else if ($reader.wordAt($p) == 0x22656d616e22202c &&
            $reader.wordAt($p + 2) == 0x203a22656d616e22) {
          $p += 10;
        }
        if ($p != $key) {
          $reader.here = $p;
          name = _read1($reader, state);
          $p = $reader.here;
          $last = 2;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x6e6572727563222c &&
            $reader.wordAt($p + 4) == 0x3a2279636e657272) {
          $p += 12;
        } else if ($reader.wordAt($p) == 0x657272756322202c &&
            $reader.wordAt($p + 6) == 0x203a2279636e6572) {
          $p += 14;
        }
        if ($p != $key) {
          $reader.here = $p;
          currency = _read2($reader, state);
          $p = $reader.here;
          $last = 3;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x4574696c7073222c &&
            $reader.wordAt($p + 8) == 0x3a2264656c62616e) {
          $p += 16;
        } else if ($reader.wordAt($p) == 0x74696c707322202c &&
            $reader.wordAt($p + 8) == 0x2264656c62616e45 &&
            $reader.wordAt($p + 10) == 0x203a2264656c6261) {
          $p += 18;
        }
        if ($p != $key) {
          {
            int $value = $reader.wordAt($p);
            bool $yes = ($value & 0xffffffff) == 0x65757274;
            if ($yes || ($value & 0xffffffffff) == 0x65736c6166) {
              splitEnabled = $yes;
              $p = $p + ($yes ? 4 : 5);
            } else {
              $reader.here = $p;
              splitEnabled = _read3($reader, state);
              $p = $reader.here;
            }
          }
          $last = 4;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x3a22646e696b222c) {
          $p += 8;
        } else if ($reader.wordAt($p) == 0x22646e696b22202c &&
            $reader.wordAt($p + 2) == 0x203a22646e696b22) {
          $p += 10;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            kind = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            kind = _read4($reader, state);
            $p = $reader.here;
          }
          $last = 5;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x745370697274222c &&
            $reader.wordAt($p + 5) == 0x3a22747261745370) {
          $p += 13;
        } else if ($reader.wordAt($p) == 0x537069727422202c &&
            $reader.wordAt($p + 7) == 0x203a227472617453) {
          $p += 15;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            tripStart = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            tripStart = _read5($reader, state);
            $p = $reader.here;
          }
          $last = 6;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x614470697274222c &&
            $reader.wordAt($p + 4) == 0x3a22737961447069) {
          $p += 12;
        } else if ($reader.wordAt($p) == 0x447069727422202c &&
            $reader.wordAt($p + 6) == 0x203a227379614470) {
          $p += 14;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              tripDays = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              tripDays = _read6($reader, state);
              $p = $reader.here;
            }
          }
          $last = 7;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make(
        $reader,
        state,
        groupId,
        name,
        currency,
        splitEnabled,
        kind,
        tripStart,
        tripDays,
      );
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      groupId,
      name,
      currency,
      splitEnabled,
      kind,
      tripStart,
      tripDays,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static UpdateGroup? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    Object? name,
    Object? currency,
    Object? splitEnabled,
    Object? kind,
    Object? tripStart,
    Object? tripDays,
  ) {
    _$UpdateGroupDraft $o = _$UpdateGroupDraft()
      ..groupId = groupId
      ..name = name
      ..currency = currency
      ..splitEnabled = splitEnabled
      ..kind = kind
      ..tripStart = tripStart
      ..tripDays = tripDays;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x644970756f726722 &&
              $reader.wordAt($p + 2) == 0x3a22644970756f72) {
            int $at = $reader.spaceAt($p + 10);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.groupId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.groupId = _read0($reader, state);
                $p = $reader.here;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22656d616e22) {
            int $at = $reader.spaceAt($p + 7);
            $reader.here = $at;
            $o.name = _read1($reader, state);
            $p = $reader.here;
            $last = 2;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 2:
          if ($reader.wordAt($p) == 0x636e657272756322 &&
              $reader.wordAt($p + 3) == 0x3a2279636e657272) {
            int $at = $reader.spaceAt($p + 11);
            $reader.here = $at;
            $o.currency = _read2($reader, state);
            $p = $reader.here;
            $last = 3;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 3:
          if ($reader.wordAt($p) == 0x6e4574696c707322 &&
              $reader.wordAt($p + 7) == 0x3a2264656c62616e) {
            int $at = $reader.spaceAt($p + 15);
            {
              int $value = $reader.wordAt($at);
              bool $yes = ($value & 0xffffffff) == 0x65757274;
              if ($yes || ($value & 0xffffffffff) == 0x65736c6166) {
                $o.splitEnabled = $yes;
                $p = $at + ($yes ? 4 : 5);
                $last = 4;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.splitEnabled = _read3($reader, state);
                $p = $reader.here;
                $last = 4;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 4:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22646e696b22) {
            int $at = $reader.spaceAt($p + 7);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.kind = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 5;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.kind = _read4($reader, state);
              $p = $reader.here;
              $last = 5;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 5:
          if ($reader.wordAt($p) == 0x6174537069727422 &&
              $reader.wordAt($p + 4) == 0x3a22747261745370) {
            int $at = $reader.spaceAt($p + 12);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.tripStart = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 6;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.tripStart = _read5($reader, state);
              $p = $reader.here;
              $last = 6;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 6:
          if ($reader.wordAt($p) == 0x7961447069727422 &&
              $reader.wordAt($p + 3) == 0x3a22737961447069) {
            int $at = $reader.spaceAt($p + 11);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.tripDays = $value;
                $p = $reader.to;
                $last = 7;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.tripDays = _read6($reader, state);
                $p = $reader.here;
                $last = 7;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.groupId = _read0($reader, state);
        case 1:
          $o.name = _read1($reader, state);
        case 2:
          $o.currency = _read2($reader, state);
        case 3:
          $o.splitEnabled = _read3($reader, state);
        case 4:
          $o.kind = _read4($reader, state);
        case 5:
          $o.tripStart = _read5($reader, state);
        case 6:
          $o.tripDays = _read6($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.groupId,
      $o.name,
      $o.currency,
      $o.splitEnabled,
      $o.kind,
      $o.tripStart,
      $o.tripDays,
    );
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);

    return groupId;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? name;
    name = state.string($reader.filled(), path, 'name', _messages, trim: true);

    return name;
  }

  static Object? _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? currency;
    currency = state.string(
      $reader.filled(),
      path,
      'currency',
      _messages,
      trim: true,
      textCase: 2,
    );

    return currency;
  }

  static Object? _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? splitEnabled;
    splitEnabled = state.boolean(
      $reader.boolean(),
      path,
      'splitEnabled',
      _messages,
    );

    return splitEnabled;
  }

  static Object? _read4(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? kind;
    kind = state.string($reader.filled(), path, 'kind', _messages);

    return kind;
  }

  static Object? _read5(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? tripStart;
    tripStart = state.string($reader.filled(), path, 'tripStart', _messages);

    return tripStart;
  }

  static Object? _read6(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? tripDays;
    tripDays = state.integer($reader.integer(), path, 'tripDays', _messages);

    return tripDays;
  }

  @pragma('vm:prefer-inline')
  static UpdateGroup? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? name,
    Object? currency,
    Object? splitEnabled,
    Object? kind,
    Object? tripStart,
    Object? tripDays,
  ) {
    const List<Object> path = <Object>[];
    $reader.end();
    int issuesBefore = state.issues.length;
    if (groupId is int) {
      if (!(groupId > 0)) {
        state.fail(
          path,
          'groupId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          groupId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (name is String) {
      if (!(name.runes.length >= 1 && name.runes.length <= 80)) {
        state.fail(
          path,
          'name',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          name,
          params: const <String, Object?>{'min': 1, 'max': 80},
          messages: _messages,
        );
      }
    }
    if (currency is String) {
      if (!(_r0.hasMatch(currency))) {
        state.fail(
          path,
          'currency',
          IssueCodes.regex,
          DefaultMessages.regex,
          currency,
          message: 'Expected a 3-letter currency code',
          messages: _messages,
        );
      }
    }
    if (kind is String) {
      if (!(const <String>{'monthly', 'trip'}.contains(kind))) {
        state.fail(
          path,
          'kind',
          IssueCodes.inList,
          DefaultMessages.inList,
          kind,
          params: const <String, Object?>{'values': 'monthly, and trip'},
          messages: _messages,
        );
      }
    }
    if (tripStart is String) {
      if (!(const DateFormatted('Y-m-d')
          .check(tripStart, state.context(path, 'tripStart', tripStart)))) {
        state.failRule(
          const DateFormatted('Y-m-d'),
          path,
          'tripStart',
          tripStart,
          _messages,
        );
      }
    }
    if (tripDays is int) {
      if (!(tripDays >= 1)) {
        state.fail(
          path,
          'tripDays',
          IssueCodes.min,
          DefaultMessages.min,
          tripDays,
          params: const <String, Object?>{'min': 1},
          messages: _messages,
        );
      } else if (!(tripDays <= 366)) {
        state.fail(
          path,
          'tripDays',
          IssueCodes.max,
          DefaultMessages.max,
          tripDays,
          params: const <String, Object?>{'max': 366},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return UpdateGroup(
      groupId: groupId is Undefined ? null : groupId as int?,
      name: name is Undefined ? null : name as String?,
      currency: currency is Undefined ? null : currency as String?,
      splitEnabled: splitEnabled is Undefined ? null : splitEnabled as bool?,
      kind: kind is Undefined ? null : kind as String?,
      tripStart: tripStart is Undefined ? null : tripStart as String?,
      tripDays: tripDays is Undefined ? null : tripDays as int?,
    );
  }

  @override
  UpdateGroup fromMap(Map<String, dynamic> map) {
    return UpdateGroup(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      name: map['name'] == null ? null : (map['name'] as String),
      currency: map['currency'] == null ? null : (map['currency'] as String),
      splitEnabled: map['splitEnabled'] == null
          ? null
          : (map['splitEnabled'] as bool),
      kind: map['kind'] == null ? null : (map['kind'] as String),
      tripStart: map['tripStart'] == null ? null : (map['tripStart'] as String),
      tripDays: map['tripDays'] == null
          ? null
          : ((map['tripDays'] as num).toInt()),
    );
  }

  @override
  Map<String, dynamic> toMap(UpdateGroup dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      'name': dto.name,
      'currency': dto.currency,
      'splitEnabled': dto.splitEnabled,
      'kind': dto.kind,
      'tripStart': dto.tripStart,
      'tripDays': dto.tripDays,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeUpdateGroup(object as UpdateGroup, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'UpdateGroup',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'name': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'minLength': 1,
          'maxLength': 80,
          'description': 'New group name.',
        },
        'currency': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'pattern': '^(?:[A-Z]{3})\$',
          'description':
              'New currency. 3-letter currency code, e.g. "THB" or "USD".',
        },
        'splitEnabled': <String, dynamic>{
          'type': <dynamic>['boolean', 'null'],
          'description': 'Turn on to split costs: each expense has a payer, and the members settle up each month.',
        },
        'kind': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'enum': <dynamic>['monthly', 'trip'],
          'description': '"monthly" (budget and totals per month) or "trip" (one budget, no months: every expense counts, for a one-time event).',
        },
        'tripStart': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'description':
              'Trip only: the first day, YYYY-MM-DD. Defaults to today.',
        },
        'tripDays': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'minimum': 1,
          'maximum': 366,
          'description': 'Trip only: how many days the trip lasts.',
        },
      },
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'tripStart',
    ], const DateFormatted('Y-m-d').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [UpdateGroup], as `toMap()` gives it.
void $writeUpdateGroup(UpdateGroup dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x4970756f7267227b);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    writer.end(at);
    writer.integer(dto.groupId);
    at = writer.begin();
    writer.word(at, 0x3a22656d616e222c);
    at += 8;
    writer.end(at);
    writer.string(dto.name);
    at = writer.begin();
    writer.word(at, 0x6e6572727563222c);
    writer.word(at + 8, 0x3a227963);
    at += 12;
    writer.end(at);
    writer.string(dto.currency);
    at = writer.begin();
    writer.word(at, 0x4574696c7073222c);
    writer.word(at + 8, 0x3a2264656c62616e);
    at += 16;
    writer.end(at);
    writer.boolean(dto.splitEnabled);
    at = writer.begin();
    writer.word(at, 0x3a22646e696b222c);
    at += 8;
    writer.end(at);
    writer.string(dto.kind);
    at = writer.begin();
    writer.word(at, 0x745370697274222c);
    writer.word(at + 8, 0x3a22747261);
    at += 13;
    writer.end(at);
    writer.string(dto.tripStart);
    at = writer.begin();
    writer.word(at, 0x614470697274222c);
    writer.word(at + 8, 0x3a227379);
    at += 12;
    writer.end(at);
    writer.integer(dto.tripDays);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$UpdateGroupDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$UpdateGroupDto._nameKey);
  writer.string(dto.name);
  writer.run(_$UpdateGroupDto._currencyKey);
  writer.string(dto.currency);
  writer.run(_$UpdateGroupDto._splitEnabledKey);
  writer.boolean(dto.splitEnabled);
  writer.run(_$UpdateGroupDto._kindKey);
  writer.string(dto.kind);
  writer.run(_$UpdateGroupDto._tripStartKey);
  writer.string(dto.tripStart);
  writer.run(_$UpdateGroupDto._tripDaysKey);
  writer.integer(dto.tripDays);
  writer.run(_$UpdateGroupDto._end);
}

/// The values of a [UpdateGroup] while its JSON is read.
final class _$UpdateGroupDraft {
  Object? groupId = undefined;
  Object? name = undefined;
  Object? currency = undefined;
  Object? splitEnabled = undefined;
  Object? kind = undefined;
  Object? tripStart = undefined;
  Object? tripDays = undefined;
}

/// The checks, the converter and the JSON Schema of [SetBudget].
const DtoSchema<SetBudget> $SetBudgetDto = _$SetBudgetDto();

class _$SetBudgetDto extends DtoSchema<SetBudget>
    implements JsonObjectWriter, JsonObjectReader {
  const _$SetBudgetDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'groupId',
    'month',
    'budget',
  ]);

  @override
  Type get type => SetBudget;

  @override
  String get name => 'SetBudget';

  @override
  bool get hasChecks => true;

  @override
  bool get usesRequiredWhen => false;

  @override
  SetBudget? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // groupId: int?
    Object? groupId = state.integer(
      state.read(input, 'groupId', emptyToNull: true),
      path,
      'groupId',
      _messages,
    );
    // month: String
    Object? month = state.string(
      state.read(input, 'month', emptyToNull: true),
      path,
      'month',
      _messages,
      trim: true,
    );
    if (month == null || month is Undefined)
      state.required(path, 'month', _messages);
    // budget: Maybe<num?>
    Object? budget = state.number(
      state.read(input, 'budget', emptyToNull: true),
      path,
      'budget',
      _messages,
    );
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (groupId is int) {
      if (!(groupId > 0)) {
        state.fail(
          path,
          'groupId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          groupId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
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
    if (budget is num) {
      if (!(budget >= 0)) {
        state.fail(
          path,
          'budget',
          IssueCodes.min,
          DefaultMessages.min,
          budget,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      } else if (!(budget <= 1000000000)) {
        state.fail(
          path,
          'budget',
          IssueCodes.max,
          DefaultMessages.max,
          budget,
          params: const <String, Object?>{'max': 1000000000},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return SetBudget(
      groupId: groupId is Undefined ? null : groupId as int?,
      month: month as String,
      budget: budget is Undefined
          ? const Maybe<num?>.missing()
          : Maybe<num?>(budget as num?),
    );
  }

  @override
  SetBudget? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
    String? month;
    Object? budget = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 3) == 0x203a22644970756f) {
          $p += 11;
        } else if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 2) == 0x3a22644970756f72) {
          $p += 10;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              groupId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              groupId = _read0($reader, state);
              $p = $reader.here;
            }
          }
          $last = 1;
        }
      }
      if ($reader.wordAt($p) == 0x2268746e6f6d222c &&
          $reader.wordAt($p + 1) == 0x3a2268746e6f6d22) {
        $p += 9;
      } else if ($reader.wordAt($p) == 0x68746e6f6d22202c &&
          $reader.wordAt($p + 3) == 0x203a2268746e6f6d) {
        $p += 11;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      month = _read1($reader, state);
      $p = $reader.here;
      $last = 2;
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x746567647562222c &&
            $reader.wordAt($p + 2) == 0x3a22746567647562) {
          $p += 10;
        } else if ($reader.wordAt($p) == 0x656764756222202c &&
            $reader.wordAt($p + 4) == 0x203a227465676475) {
          $p += 12;
        }
        if ($p != $key) {
          $reader.here = $p;
          budget = _read2($reader, state);
          $p = $reader.here;
          $last = 3;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, groupId, month, budget);
    }
    return _readRest($reader, state, $last, $p, groupId, month, budget);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static SetBudget? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    String? month,
    Object? budget,
  ) {
    _$SetBudgetDraft $o = _$SetBudgetDraft()
      ..groupId = groupId
      ..month = month
      ..budget = budget;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x644970756f726722 &&
              $reader.wordAt($p + 2) == 0x3a22644970756f72) {
            int $at = $reader.spaceAt($p + 10);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.groupId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.groupId = _read0($reader, state);
                $p = $reader.here;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x3a2268746e6f6d22) {
            int $at = $reader.spaceAt($p + 8);
            $reader.here = $at;
            $o.month = _read1($reader, state);
            $p = $reader.here;
            $last = 2;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 2:
          if ($reader.wordAt($p) == 0x2274656764756222 &&
              $reader.wordAt($p + 1) == 0x3a22746567647562) {
            int $at = $reader.spaceAt($p + 9);
            $reader.here = $at;
            $o.budget = _read2($reader, state);
            $p = $reader.here;
            $last = 3;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.groupId = _read0($reader, state);
        case 1:
          $o.month = _read1($reader, state);
        case 2:
          $o.budget = _read2($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.groupId, $o.month, $o.budget);
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);

    return groupId;
  }

  static String _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? month;
    month = state.string(
      $reader.filled(),
      path,
      'month',
      _messages,
      trim: true,
    );
    if (month == null || month is Undefined) $reader.giveUp();

    return month as String;
  }

  static Object? _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? budget;
    budget = state.number($reader.number(), path, 'budget', _messages);

    return budget;
  }

  @pragma('vm:prefer-inline')
  static SetBudget? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? month,
    Object? budget,
  ) {
    const List<Object> path = <Object>[];
    if (month == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
    if (groupId is int) {
      if (!(groupId > 0)) {
        state.fail(
          path,
          'groupId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          groupId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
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
    if (budget is num) {
      if (!(budget >= 0)) {
        state.fail(
          path,
          'budget',
          IssueCodes.min,
          DefaultMessages.min,
          budget,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      } else if (!(budget <= 1000000000)) {
        state.fail(
          path,
          'budget',
          IssueCodes.max,
          DefaultMessages.max,
          budget,
          params: const <String, Object?>{'max': 1000000000},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return SetBudget(
      groupId: groupId is Undefined ? null : groupId as int?,
      month: month as String,
      budget: budget is Undefined
          ? const Maybe<num?>.missing()
          : Maybe<num?>(budget as num?),
    );
  }

  @override
  void crossCheck(SetBudget dto, DtoState state, List<Object> path) {
    dto.validate(DtoErrors(state, path));
  }

  @override
  SetBudget fromMap(Map<String, dynamic> map) {
    return SetBudget(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      month: map['month'] as String,
      budget: map.containsKey('budget')
          ? Maybe<num?>(map['budget'] == null ? null : (map['budget'] as num))
          : const Maybe<num?>.missing(),
    );
  }

  @override
  Map<String, dynamic> toMap(SetBudget dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      'month': dto.month,
      if (dto.budget case Maybe<num?>(isPresent: true, value: num? budget))
        'budget': budget,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeSetBudget(object as SetBudget, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'SetBudget',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'month': <String, dynamic>{
          'type': 'string',
          'description': 'Month in YYYY-MM format.',
        },
        'budget': <String, dynamic>{
          'type': <dynamic>['number', 'null'],
          'minimum': 0,
          'maximum': 1000000000,
          'description': 'Monthly budget in dollars. Pass null to clear the budget of this month, so the one before carries forward again.',
        },
      },
      'required': <dynamic>['month'],
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'month',
    ], const DateFormatted('Y-m').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [SetBudget], as `toMap()` gives it.
void $writeSetBudget(SetBudget dto, JsonWriter writer) {
  writer.startObject();
  writer.key('groupId');
  writer.integer(dto.groupId);
  writer.key('month');
  writer.string(dto.month);
  if (dto.budget case Maybe<num?>(isPresent: true, value: num? budget)) {
    writer.key('budget');
    writer.value(budget);
  }
  writer.endObject();
}

/// The values of a [SetBudget] while its JSON is read.
final class _$SetBudgetDraft {
  Object? groupId = undefined;
  String? month;
  Object? budget = undefined;
}

/// The checks, the converter and the JSON Schema of [Invite].
const DtoSchema<Invite> $InviteDto = _$InviteDto();

class _$InviteDto extends DtoSchema<Invite>
    implements JsonObjectWriter, JsonObjectReader {
  const _$InviteDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'groupId',
    'accountId',
    'email',
  ]);
  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _accountIdKey = JsonRun(',"accountId":');
  static final JsonRun _emailKey = JsonRun(',"email":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => Invite;

  @override
  String get name => 'Invite';

  @override
  bool get usesRequiredWhen => false;

  @override
  Invite? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // groupId: int?
    Object? groupId = state.integer(
      state.read(input, 'groupId', emptyToNull: true),
      path,
      'groupId',
      _messages,
    );
    // accountId: int?
    Object? accountId = state.integer(
      state.read(input, 'accountId', emptyToNull: true),
      path,
      'accountId',
      _messages,
    );
    // email: String
    Object? email = state.string(
      state.read(input, 'email', emptyToNull: true),
      path,
      'email',
      _messages,
      trim: true,
      textCase: 1,
    );
    if (email == null || email is Undefined)
      state.required(path, 'email', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (groupId is int) {
      if (!(groupId > 0)) {
        state.fail(
          path,
          'groupId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          groupId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (accountId is int) {
      if (!(accountId > 0)) {
        state.fail(
          path,
          'accountId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          accountId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (email is String) {
      if (!(Patterns.email.hasMatch(email))) {
        state.fail(
          path,
          'email',
          IssueCodes.email,
          DefaultMessages.email,
          email,
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return Invite(
      groupId: groupId is Undefined ? null : groupId as int?,
      accountId: accountId is Undefined ? null : accountId as int?,
      email: email as String,
    );
  }

  @override
  Invite? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
    Object? accountId = undefined;
    String? email;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 3) == 0x203a22644970756f) {
          $p += 11;
        } else if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 2) == 0x3a22644970756f72) {
          $p += 10;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              groupId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              groupId = _read0($reader, state);
              $p = $reader.here;
            }
          }
          $last = 1;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x6e756f636361222c &&
            $reader.wordAt($p + 5) == 0x3a226449746e756f) {
          $p += 13;
        } else if ($reader.wordAt($p) == 0x756f63636122202c &&
            $reader.wordAt($p + 7) == 0x203a226449746e75) {
          $p += 15;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              accountId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              accountId = _read1($reader, state);
              $p = $reader.here;
            }
          }
          $last = 2;
        }
      }
      if ($reader.wordAt($p) == 0x226c69616d65222c &&
          $reader.wordAt($p + 1) == 0x3a226c69616d6522) {
        $p += 9;
      } else if ($reader.wordAt($p) == 0x6c69616d6522202c &&
          $reader.wordAt($p + 3) == 0x203a226c69616d65) {
        $p += 11;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      email = _read2($reader, state);
      $p = $reader.here;
      $last = 3;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, groupId, accountId, email);
    }
    return _readRest($reader, state, $last, $p, groupId, accountId, email);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static Invite? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    Object? accountId,
    String? email,
  ) {
    _$InviteDraft $o = _$InviteDraft()
      ..groupId = groupId
      ..accountId = accountId
      ..email = email;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x644970756f726722 &&
              $reader.wordAt($p + 2) == 0x3a22644970756f72) {
            int $at = $reader.spaceAt($p + 10);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.groupId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.groupId = _read0($reader, state);
                $p = $reader.here;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x746e756f63636122 &&
              $reader.wordAt($p + 4) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.accountId = $value;
                $p = $reader.to;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.accountId = _read1($reader, state);
                $p = $reader.here;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 2:
          if ($reader.wordAt($p) == 0x3a226c69616d6522) {
            int $at = $reader.spaceAt($p + 8);
            $reader.here = $at;
            $o.email = _read2($reader, state);
            $p = $reader.here;
            $last = 3;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.groupId = _read0($reader, state);
        case 1:
          $o.accountId = _read1($reader, state);
        case 2:
          $o.email = _read2($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.groupId, $o.accountId, $o.email);
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);

    return groupId;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? accountId;
    accountId = state.integer($reader.integer(), path, 'accountId', _messages);

    return accountId;
  }

  static String _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? email;
    email = state.string(
      $reader.filled(),
      path,
      'email',
      _messages,
      trim: true,
      textCase: 1,
    );
    if (email == null || email is Undefined) $reader.giveUp();

    return email as String;
  }

  @pragma('vm:prefer-inline')
  static Invite? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? accountId,
    Object? email,
  ) {
    const List<Object> path = <Object>[];
    if (email == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
    if (groupId is int) {
      if (!(groupId > 0)) {
        state.fail(
          path,
          'groupId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          groupId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (accountId is int) {
      if (!(accountId > 0)) {
        state.fail(
          path,
          'accountId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          accountId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (email is String) {
      if (!(Patterns.email.hasMatch(email))) {
        state.fail(
          path,
          'email',
          IssueCodes.email,
          DefaultMessages.email,
          email,
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return Invite(
      groupId: groupId is Undefined ? null : groupId as int?,
      accountId: accountId is Undefined ? null : accountId as int?,
      email: email as String,
    );
  }

  @override
  Invite fromMap(Map<String, dynamic> map) {
    return Invite(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      accountId: map['accountId'] == null
          ? null
          : ((map['accountId'] as num).toInt()),
      email: map['email'] as String,
    );
  }

  @override
  Map<String, dynamic> toMap(Invite dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      'accountId': dto.accountId,
      'email': dto.email,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeInvite(object as Invite, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'Invite',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID, for invite_group_member (see list_groups).',
        },
        'accountId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description':
              'Wallet ID, for invite_wallet_member (see list_wallets).',
        },
        'email': <String, dynamic>{
          'type': 'string',
          'format': 'email',
          'description':
              'Gmail address of the person. They join when they next sign in.',
        },
      },
      'required': <dynamic>['email'],
    };
  }
}

/// Writes the JSON of [Invite], as `toMap()` gives it.
void $writeInvite(Invite dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x4970756f7267227b);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    writer.end(at);
    writer.integer(dto.groupId);
    at = writer.begin();
    writer.word(at, 0x6e756f636361222c);
    writer.word(at + 8, 0x3a22644974);
    at += 13;
    writer.end(at);
    writer.integer(dto.accountId);
    at = writer.begin();
    writer.word(at, 0x226c69616d65222c);
    writer.word(at + 8, 0x223a);
    at += 10;
    at = writer.putText(at, dto.email);
    writer.word(at, 0x7d22);
    at += 2;
    writer.end(at);
    return;
  }
  writer.run(_$InviteDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$InviteDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$InviteDto._emailKey);
  writer.string(dto.email);
  writer.run(_$InviteDto._end);
}

/// The values of a [Invite] while its JSON is read.
final class _$InviteDraft {
  Object? groupId = undefined;
  Object? accountId = undefined;
  String? email;
}

/// The checks, the converter and the JSON Schema of [NoInput].
const DtoSchema<NoInput> $NoInputDto = _$NoInputDto();

class _$NoInputDto extends DtoSchema<NoInput>
    implements JsonObjectWriter, JsonObjectReader {
  const _$NoInputDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[]);
  static final JsonRun _end = JsonRun('{}');

  @override
  Type get type => NoInput;

  @override
  String get name => 'NoInput';

  @override
  bool get usesRequiredWhen => false;

  @override
  NoInput? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (state.issues.length != issuesBefore) return null;
    return NoInput();
  }

  @override
  NoInput? readObject(JsonBodyReader $reader, DtoState state) {
    for (
      int $at = $reader.firstKey(_jsonKeys);
      $at != JsonKeys.end;
      $at = $reader.nextKey(_jsonKeys, $at)
    ) {
      switch ($at) {
        default:
          $reader.skip();
      }
    }
    $reader.end();
    return NoInput();
  }

  @override
  NoInput fromMap(Map<String, dynamic> map) {
    return NoInput();
  }

  @override
  Map<String, dynamic> toMap(NoInput dto) {
    return <String, dynamic>{};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeNoInput(object as NoInput, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'NoInput',
      'properties': <String, dynamic>{},
    };
  }
}

/// Writes the JSON of [NoInput], as `toMap()` gives it.
void $writeNoInput(NoInput dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x7d7b);
    at += 2;
    writer.end(at);
    return;
  }
  writer.run(_$NoInputDto._end);
}

/// The checks, the converter and the JSON Schema of [GroupRef].
const DtoSchema<GroupRef> $GroupRefDto = _$GroupRefDto();

class _$GroupRefDto extends DtoSchema<GroupRef>
    implements JsonObjectWriter, JsonObjectReader {
  const _$GroupRefDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['groupId']);
  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => GroupRef;

  @override
  String get name => 'GroupRef';

  @override
  bool get usesRequiredWhen => false;

  @override
  GroupRef? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // groupId: int
    Object? groupId = state.integer(
      state.read(input, 'groupId'),
      path,
      'groupId',
      _messages,
    );
    if (groupId == null || groupId is Undefined)
      state.required(path, 'groupId', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (groupId is int) {
      if (!(groupId > 0)) {
        state.fail(
          path,
          'groupId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          groupId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return GroupRef(groupId: groupId as int);
  }

  @override
  GroupRef? readObject(JsonBodyReader $reader, DtoState state) {
    int? groupId;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x644970756f726722 &&
          $reader.wordAt($p + 3) == 0x203a22644970756f) {
        $p += 11;
      } else if ($reader.wordAt($p) == 0x644970756f726722 &&
          $reader.wordAt($p + 2) == 0x3a22644970756f72) {
        $p += 10;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          groupId = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          groupId = _read0($reader, state);
          $p = $reader.here;
        }
      }
      $last = 1;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, groupId);
    }
    return _readRest($reader, state, $last, $p, groupId);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static GroupRef? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    int? groupId,
  ) {
    _$GroupRefDraft $o = _$GroupRefDraft()..groupId = groupId;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x644970756f726722 &&
              $reader.wordAt($p + 2) == 0x3a22644970756f72) {
            int $at = $reader.spaceAt($p + 10);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.groupId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.groupId = _read0($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.groupId);
  }

  static int _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);
    if (groupId == null || groupId is Undefined) $reader.giveUp();

    return groupId as int;
  }

  @pragma('vm:prefer-inline')
  static GroupRef? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
  ) {
    const List<Object> path = <Object>[];
    if (groupId == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
    if (groupId is int) {
      if (!(groupId > 0)) {
        state.fail(
          path,
          'groupId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          groupId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return GroupRef(groupId: groupId as int);
  }

  @override
  GroupRef fromMap(Map<String, dynamic> map) {
    return GroupRef(groupId: (map['groupId'] as num).toInt());
  }

  @override
  Map<String, dynamic> toMap(GroupRef dto) {
    return <String, dynamic>{'groupId': dto.groupId};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeGroupRef(object as GroupRef, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'GroupRef',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
      },
      'required': <dynamic>['groupId'],
    };
  }
}

/// Writes the JSON of [GroupRef], as `toMap()` gives it.
void $writeGroupRef(GroupRef dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x4970756f7267227b);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    at = writer.putInt(at, dto.groupId);
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$GroupRefDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$GroupRefDto._end);
}

/// The values of a [GroupRef] while its JSON is read.
final class _$GroupRefDraft {
  int? groupId;
}

/// The checks, the converter and the JSON Schema of [GroupItemRef].
const DtoSchema<GroupItemRef> $GroupItemRefDto = _$GroupItemRefDto();

class _$GroupItemRefDto extends DtoSchema<GroupItemRef>
    implements JsonObjectWriter, JsonObjectReader {
  const _$GroupItemRefDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['groupId', 'id']);
  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _idKey = JsonRun(',"id":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => GroupItemRef;

  @override
  String get name => 'GroupItemRef';

  @override
  bool get usesRequiredWhen => false;

  @override
  GroupItemRef? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // groupId: int
    Object? groupId = state.integer(
      state.read(input, 'groupId'),
      path,
      'groupId',
      _messages,
    );
    if (groupId == null || groupId is Undefined)
      state.required(path, 'groupId', _messages);
    // id: int
    Object? id = state.integer(state.read(input, 'id'), path, 'id', _messages);
    if (id == null || id is Undefined) state.required(path, 'id', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (groupId is int) {
      if (!(groupId > 0)) {
        state.fail(
          path,
          'groupId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          groupId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (id is int) {
      if (!(id > 0)) {
        state.fail(
          path,
          'id',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          id,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return GroupItemRef(groupId: groupId as int, id: id as int);
  }

  @override
  GroupItemRef? readObject(JsonBodyReader $reader, DtoState state) {
    int? groupId;
    int? id;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x644970756f726722 &&
          $reader.wordAt($p + 3) == 0x203a22644970756f) {
        $p += 11;
      } else if ($reader.wordAt($p) == 0x644970756f726722 &&
          $reader.wordAt($p + 2) == 0x3a22644970756f72) {
        $p += 10;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          groupId = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          groupId = _read0($reader, state);
          $p = $reader.here;
        }
      }
      $last = 1;
      if (($reader.wordAt($p) & 0xffffffffffff) == 0x3a226469222c) {
        $p += 6;
      } else if ($reader.wordAt($p) == 0x203a22646922202c) {
        $p += 8;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          id = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          id = _read1($reader, state);
          $p = $reader.here;
        }
      }
      $last = 2;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, groupId, id);
    }
    return _readRest($reader, state, $last, $p, groupId, id);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static GroupItemRef? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    int? groupId,
    int? id,
  ) {
    _$GroupItemRefDraft $o = _$GroupItemRefDraft()
      ..groupId = groupId
      ..id = id;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x644970756f726722 &&
              $reader.wordAt($p + 2) == 0x3a22644970756f72) {
            int $at = $reader.spaceAt($p + 10);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.groupId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if (($reader.wordAt($p) & 0xffffffffff) == 0x3a22646922) {
            int $at = $reader.spaceAt($p + 5);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.id = $value;
                $p = $reader.to;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.groupId = _read0($reader, state);
        case 1:
          $o.id = _read1($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.groupId, $o.id);
  }

  static int _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);
    if (groupId == null || groupId is Undefined) $reader.giveUp();

    return groupId as int;
  }

  static int _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? id;
    id = state.integer($reader.integer(), path, 'id', _messages);
    if (id == null || id is Undefined) $reader.giveUp();

    return id as int;
  }

  @pragma('vm:prefer-inline')
  static GroupItemRef? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? id,
  ) {
    const List<Object> path = <Object>[];
    if (groupId == null) $reader.giveUp();
    if (id == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
    if (groupId is int) {
      if (!(groupId > 0)) {
        state.fail(
          path,
          'groupId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          groupId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (id is int) {
      if (!(id > 0)) {
        state.fail(
          path,
          'id',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          id,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return GroupItemRef(groupId: groupId as int, id: id as int);
  }

  @override
  GroupItemRef fromMap(Map<String, dynamic> map) {
    return GroupItemRef(
      groupId: (map['groupId'] as num).toInt(),
      id: (map['id'] as num).toInt(),
    );
  }

  @override
  Map<String, dynamic> toMap(GroupItemRef dto) {
    return <String, dynamic>{'groupId': dto.groupId, 'id': dto.id};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeGroupItemRef(object as GroupItemRef, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'GroupItemRef',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'id': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'ID of the item (see the matching list tool). Needed by the MCP tools; HTTP takes it from the URL.',
        },
      },
      'required': <dynamic>['groupId', 'id'],
    };
  }
}

/// Writes the JSON of [GroupItemRef], as `toMap()` gives it.
void $writeGroupItemRef(GroupItemRef dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x4970756f7267227b);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    at = writer.putInt(at, dto.groupId);
    writer.word(at, 0x3a226469222c);
    at += 6;
    at = writer.putInt(at, dto.id);
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$GroupItemRefDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$GroupItemRefDto._idKey);
  writer.integer(dto.id);
  writer.run(_$GroupItemRefDto._end);
}

/// The values of a [GroupItemRef] while its JSON is read.
final class _$GroupItemRefDraft {
  int? groupId;
  int? id;
}

/// The checks, the converter and the JSON Schema of [GroupMemberRef].
const DtoSchema<GroupMemberRef> $GroupMemberRefDto = _$GroupMemberRefDto();

class _$GroupMemberRefDto extends DtoSchema<GroupMemberRef>
    implements JsonObjectWriter, JsonObjectReader {
  const _$GroupMemberRefDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'groupId',
    'memberId',
  ]);
  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _memberIdKey = JsonRun(',"memberId":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => GroupMemberRef;

  @override
  String get name => 'GroupMemberRef';

  @override
  bool get usesRequiredWhen => false;

  @override
  GroupMemberRef? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // groupId: int
    Object? groupId = state.integer(
      state.read(input, 'groupId'),
      path,
      'groupId',
      _messages,
    );
    if (groupId == null || groupId is Undefined)
      state.required(path, 'groupId', _messages);
    // memberId: int
    Object? memberId = state.integer(
      state.read(input, 'memberId'),
      path,
      'memberId',
      _messages,
    );
    if (memberId == null || memberId is Undefined)
      state.required(path, 'memberId', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (groupId is int) {
      if (!(groupId > 0)) {
        state.fail(
          path,
          'groupId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          groupId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (memberId is int) {
      if (!(memberId > 0)) {
        state.fail(
          path,
          'memberId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          memberId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return GroupMemberRef(groupId: groupId as int, memberId: memberId as int);
  }

  @override
  GroupMemberRef? readObject(JsonBodyReader $reader, DtoState state) {
    int? groupId;
    int? memberId;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x644970756f726722 &&
          $reader.wordAt($p + 3) == 0x203a22644970756f) {
        $p += 11;
      } else if ($reader.wordAt($p) == 0x644970756f726722 &&
          $reader.wordAt($p + 2) == 0x3a22644970756f72) {
        $p += 10;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          groupId = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          groupId = _read0($reader, state);
          $p = $reader.here;
        }
      }
      $last = 1;
      if ($reader.wordAt($p) == 0x7265626d656d222c &&
          $reader.wordAt($p + 4) == 0x3a2264497265626d) {
        $p += 12;
      } else if ($reader.wordAt($p) == 0x65626d656d22202c &&
          $reader.wordAt($p + 6) == 0x203a226449726562) {
        $p += 14;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          memberId = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          memberId = _read1($reader, state);
          $p = $reader.here;
        }
      }
      $last = 2;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, groupId, memberId);
    }
    return _readRest($reader, state, $last, $p, groupId, memberId);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static GroupMemberRef? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    int? groupId,
    int? memberId,
  ) {
    _$GroupMemberRefDraft $o = _$GroupMemberRefDraft()
      ..groupId = groupId
      ..memberId = memberId;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x644970756f726722 &&
              $reader.wordAt($p + 2) == 0x3a22644970756f72) {
            int $at = $reader.spaceAt($p + 10);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.groupId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x497265626d656d22 &&
              $reader.wordAt($p + 3) == 0x3a2264497265626d) {
            int $at = $reader.spaceAt($p + 11);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.memberId = $value;
                $p = $reader.to;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.groupId = _read0($reader, state);
        case 1:
          $o.memberId = _read1($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.groupId, $o.memberId);
  }

  static int _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);
    if (groupId == null || groupId is Undefined) $reader.giveUp();

    return groupId as int;
  }

  static int _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? memberId;
    memberId = state.integer($reader.integer(), path, 'memberId', _messages);
    if (memberId == null || memberId is Undefined) $reader.giveUp();

    return memberId as int;
  }

  @pragma('vm:prefer-inline')
  static GroupMemberRef? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? memberId,
  ) {
    const List<Object> path = <Object>[];
    if (groupId == null) $reader.giveUp();
    if (memberId == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
    if (groupId is int) {
      if (!(groupId > 0)) {
        state.fail(
          path,
          'groupId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          groupId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (memberId is int) {
      if (!(memberId > 0)) {
        state.fail(
          path,
          'memberId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          memberId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return GroupMemberRef(groupId: groupId as int, memberId: memberId as int);
  }

  @override
  GroupMemberRef fromMap(Map<String, dynamic> map) {
    return GroupMemberRef(
      groupId: (map['groupId'] as num).toInt(),
      memberId: (map['memberId'] as num).toInt(),
    );
  }

  @override
  Map<String, dynamic> toMap(GroupMemberRef dto) {
    return <String, dynamic>{'groupId': dto.groupId, 'memberId': dto.memberId};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeGroupMemberRef(object as GroupMemberRef, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'GroupMemberRef',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'memberId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Member ID (see list_group_members).',
        },
      },
      'required': <dynamic>['groupId', 'memberId'],
    };
  }
}

/// Writes the JSON of [GroupMemberRef], as `toMap()` gives it.
void $writeGroupMemberRef(GroupMemberRef dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x4970756f7267227b);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    at = writer.putInt(at, dto.groupId);
    writer.word(at, 0x7265626d656d222c);
    writer.word(at + 8, 0x3a226449);
    at += 12;
    at = writer.putInt(at, dto.memberId);
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$GroupMemberRefDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$GroupMemberRefDto._memberIdKey);
  writer.integer(dto.memberId);
  writer.run(_$GroupMemberRefDto._end);
}

/// The values of a [GroupMemberRef] while its JSON is read.
final class _$GroupMemberRefDraft {
  int? groupId;
  int? memberId;
}
