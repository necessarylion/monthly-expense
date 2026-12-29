// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_item.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CreateShoppingItem].
const DtoSchema<CreateShoppingItem> $CreateShoppingItemDto =
    _$CreateShoppingItemDto();

class _$CreateShoppingItemDto extends DtoSchema<CreateShoppingItem>
    implements JsonObjectWriter, JsonObjectReader {
  const _$CreateShoppingItemDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['groupId', 'name']);
  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _nameKey = JsonRun(',"name":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => CreateShoppingItem;

  @override
  String get name => 'CreateShoppingItem';

  @override
  bool get usesRequiredWhen => false;

  @override
  CreateShoppingItem? convert(
    Object? input,
    DtoState state,
    List<Object> path,
  ) {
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
    return CreateShoppingItem(
      groupId: groupId is Undefined ? null : groupId as int?,
      name: name as String,
    );
  }

  @override
  CreateShoppingItem? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
    String? name;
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
      if ($reader.wordAt($p) == 0x3a22656d616e222c) {
        $p += 8;
      } else if ($reader.wordAt($p) == 0x22656d616e22202c &&
          $reader.wordAt($p + 2) == 0x203a22656d616e22) {
        $p += 10;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      name = _read1($reader, state);
      $p = $reader.here;
      $last = 2;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, groupId, name);
    }
    return _readRest($reader, state, $last, $p, groupId, name);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static CreateShoppingItem? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    String? name,
  ) {
    _$CreateShoppingItemDraft $o = _$CreateShoppingItemDraft()
      ..groupId = groupId
      ..name = name;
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
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.groupId = _read0($reader, state);
        case 1:
          $o.name = _read1($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.groupId, $o.name);
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);

    return groupId;
  }

  static String _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? name;
    name = state.string($reader.filled(), path, 'name', _messages, trim: true);
    if (name == null || name is Undefined) $reader.giveUp();

    return name as String;
  }

  @pragma('vm:prefer-inline')
  static CreateShoppingItem? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? name,
  ) {
    const List<Object> path = <Object>[];
    if (name == null) $reader.giveUp();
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
    return CreateShoppingItem(
      groupId: groupId is Undefined ? null : groupId as int?,
      name: name as String,
    );
  }

  @override
  CreateShoppingItem fromMap(Map<String, dynamic> map) {
    return CreateShoppingItem(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      name: map['name'] as String,
    );
  }

  @override
  Map<String, dynamic> toMap(CreateShoppingItem dto) {
    return <String, dynamic>{'groupId': dto.groupId, 'name': dto.name};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeCreateShoppingItem(object as CreateShoppingItem, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'CreateShoppingItem',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'name': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 200,
          'description': 'What to buy, e.g. "Milk".',
        },
      },
      'required': <dynamic>['name'],
    };
  }
}

/// Writes the JSON of [CreateShoppingItem], as `toMap()` gives it.
void $writeCreateShoppingItem(CreateShoppingItem dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x4970756f7267227b);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    writer.end(at);
    writer.integer(dto.groupId);
    at = writer.begin();
    writer.word(at, 0x3a22656d616e222c);
    writer.word(at + 8, 0x22);
    at += 9;
    at = writer.putText(at, dto.name);
    writer.word(at, 0x7d22);
    at += 2;
    writer.end(at);
    return;
  }
  writer.run(_$CreateShoppingItemDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$CreateShoppingItemDto._nameKey);
  writer.string(dto.name);
  writer.run(_$CreateShoppingItemDto._end);
}

/// The values of a [CreateShoppingItem] while its JSON is read.
final class _$CreateShoppingItemDraft {
  Object? groupId = undefined;
  String? name;
}

/// The checks, the converter and the JSON Schema of [UpdateShoppingItem].
const DtoSchema<UpdateShoppingItem> $UpdateShoppingItemDto =
    _$UpdateShoppingItemDto();

class _$UpdateShoppingItemDto extends DtoSchema<UpdateShoppingItem>
    implements JsonObjectWriter, JsonObjectReader {
  const _$UpdateShoppingItemDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'groupId',
    'id',
    'name',
    'done',
  ]);
  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _idKey = JsonRun(',"id":');
  static final JsonRun _nameKey = JsonRun(',"name":');
  static final JsonRun _doneKey = JsonRun(',"done":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => UpdateShoppingItem;

  @override
  String get name => 'UpdateShoppingItem';

  @override
  bool get usesRequiredWhen => false;

  @override
  UpdateShoppingItem? convert(
    Object? input,
    DtoState state,
    List<Object> path,
  ) {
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
    // id: int?
    Object? id = state.integer(
      state.read(input, 'id', emptyToNull: true),
      path,
      'id',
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
    // done: bool?
    Object? done = state.boolean(
      state.read(input, 'done', emptyToNull: true),
      path,
      'done',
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
    return UpdateShoppingItem(
      groupId: groupId is Undefined ? null : groupId as int?,
      id: id is Undefined ? null : id as int?,
      name: name is Undefined ? null : name as String?,
      done: done is Undefined ? null : done as bool?,
    );
  }

  @override
  UpdateShoppingItem? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
    Object? id = undefined;
    Object? name = undefined;
    Object? done = undefined;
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
        if (($reader.wordAt($p) & 0xffffffffffff) == 0x3a226469222c) {
          $p += 6;
        } else if ($reader.wordAt($p) == 0x203a22646922202c) {
          $p += 8;
        }
        if ($p != $key) {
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
          name = _read2($reader, state);
          $p = $reader.here;
          $last = 3;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x3a22656e6f64222c) {
          $p += 8;
        } else if ($reader.wordAt($p) == 0x22656e6f6422202c &&
            $reader.wordAt($p + 2) == 0x203a22656e6f6422) {
          $p += 10;
        }
        if ($p != $key) {
          {
            int $value = $reader.wordAt($p);
            bool $yes = ($value & 0xffffffff) == 0x65757274;
            if ($yes || ($value & 0xffffffffff) == 0x65736c6166) {
              done = $yes;
              $p = $p + ($yes ? 4 : 5);
            } else {
              $reader.here = $p;
              done = _read3($reader, state);
              $p = $reader.here;
            }
          }
          $last = 4;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, groupId, id, name, done);
    }
    return _readRest($reader, state, $last, $p, groupId, id, name, done);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static UpdateShoppingItem? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    Object? id,
    Object? name,
    Object? done,
  ) {
    _$UpdateShoppingItemDraft $o = _$UpdateShoppingItemDraft()
      ..groupId = groupId
      ..id = id
      ..name = name
      ..done = done;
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
              } else {
                $reader.here = $at;
                $o.id = _read1($reader, state);
                $p = $reader.here;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 2:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22656d616e22) {
            int $at = $reader.spaceAt($p + 7);
            $reader.here = $at;
            $o.name = _read2($reader, state);
            $p = $reader.here;
            $last = 3;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 3:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22656e6f6422) {
            int $at = $reader.spaceAt($p + 7);
            {
              int $value = $reader.wordAt($at);
              bool $yes = ($value & 0xffffffff) == 0x65757274;
              if ($yes || ($value & 0xffffffffff) == 0x65736c6166) {
                $o.done = $yes;
                $p = $at + ($yes ? 4 : 5);
                $last = 4;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.done = _read3($reader, state);
                $p = $reader.here;
                $last = 4;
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
        case 2:
          $o.name = _read2($reader, state);
        case 3:
          $o.done = _read3($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.groupId, $o.id, $o.name, $o.done);
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);

    return groupId;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? id;
    id = state.integer($reader.integer(), path, 'id', _messages);

    return id;
  }

  static Object? _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? name;
    name = state.string($reader.filled(), path, 'name', _messages, trim: true);

    return name;
  }

  static Object? _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? done;
    done = state.boolean($reader.boolean(), path, 'done', _messages);

    return done;
  }

  @pragma('vm:prefer-inline')
  static UpdateShoppingItem? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? id,
    Object? name,
    Object? done,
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
    return UpdateShoppingItem(
      groupId: groupId is Undefined ? null : groupId as int?,
      id: id is Undefined ? null : id as int?,
      name: name is Undefined ? null : name as String?,
      done: done is Undefined ? null : done as bool?,
    );
  }

  @override
  UpdateShoppingItem fromMap(Map<String, dynamic> map) {
    return UpdateShoppingItem(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      id: map['id'] == null ? null : ((map['id'] as num).toInt()),
      name: map['name'] == null ? null : (map['name'] as String),
      done: map['done'] == null ? null : (map['done'] as bool),
    );
  }

  @override
  Map<String, dynamic> toMap(UpdateShoppingItem dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      'id': dto.id,
      'name': dto.name,
      'done': dto.done,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeUpdateShoppingItem(object as UpdateShoppingItem, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'UpdateShoppingItem',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'id': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Item ID (see list_shopping_items). ID of the item (see the matching list tool). Needed by the MCP tools; HTTP takes it from the URL.',
        },
        'name': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'minLength': 1,
          'maxLength': 200,
          'description': 'New name.',
        },
        'done': <String, dynamic>{
          'type': <dynamic>['boolean', 'null'],
          'description': 'true when bought, false to put it back on the list.',
        },
      },
    };
  }
}

/// Writes the JSON of [UpdateShoppingItem], as `toMap()` gives it.
void $writeUpdateShoppingItem(UpdateShoppingItem dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x4970756f7267227b);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    writer.end(at);
    writer.integer(dto.groupId);
    at = writer.begin();
    writer.word(at, 0x3a226469222c);
    at += 6;
    writer.end(at);
    writer.integer(dto.id);
    at = writer.begin();
    writer.word(at, 0x3a22656d616e222c);
    at += 8;
    writer.end(at);
    writer.string(dto.name);
    at = writer.begin();
    writer.word(at, 0x3a22656e6f64222c);
    at += 8;
    writer.end(at);
    writer.boolean(dto.done);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$UpdateShoppingItemDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$UpdateShoppingItemDto._idKey);
  writer.integer(dto.id);
  writer.run(_$UpdateShoppingItemDto._nameKey);
  writer.string(dto.name);
  writer.run(_$UpdateShoppingItemDto._doneKey);
  writer.boolean(dto.done);
  writer.run(_$UpdateShoppingItemDto._end);
}

/// The values of a [UpdateShoppingItem] while its JSON is read.
final class _$UpdateShoppingItemDraft {
  Object? groupId = undefined;
  Object? id = undefined;
  Object? name = undefined;
  Object? done = undefined;
}
