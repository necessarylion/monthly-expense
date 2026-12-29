// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CreateCategory].
const DtoSchema<CreateCategory> $CreateCategoryDto = _$CreateCategoryDto();

class _$CreateCategoryDto extends DtoSchema<CreateCategory>
    implements JsonObjectWriter, JsonObjectReader {
  const _$CreateCategoryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'groupId',
    'name',
    'iconKey',
    'color',
  ]);
  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _nameKey = JsonRun(',"name":');
  static final JsonRun _iconKeyKey = JsonRun(',"iconKey":');
  static final JsonRun _colorKey = JsonRun(',"color":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => CreateCategory;

  @override
  String get name => 'CreateCategory';

  @override
  bool get usesRequiredWhen => false;

  @override
  CreateCategory? convert(Object? input, DtoState state, List<Object> path) {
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
    // iconKey: String
    Object? iconKey = state.string(
      state.read(input, 'iconKey', emptyToNull: true),
      path,
      'iconKey',
      _messages,
      trim: true,
    );
    if (iconKey == null || iconKey is Undefined)
      state.required(path, 'iconKey', _messages);
    // color: String
    Object? color = state.string(
      state.read(input, 'color', emptyToNull: true),
      path,
      'color',
      _messages,
      trim: true,
    );
    if (color == null || color is Undefined)
      state.required(path, 'color', _messages);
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
      if (!(name.runes.length >= 1 && name.runes.length <= 50)) {
        state.fail(
          path,
          'name',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          name,
          params: const <String, Object?>{'min': 1, 'max': 50},
          messages: _messages,
        );
      }
    }
    if (iconKey is String) {
      if (!(iconKey.runes.length >= 1 && iconKey.runes.length <= 50)) {
        state.fail(
          path,
          'iconKey',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          iconKey,
          params: const <String, Object?>{'min': 1, 'max': 50},
          messages: _messages,
        );
      }
    }
    if (color is String) {
      if (!(const HexColor().check(
        color,
        state.context(path, 'color', color),
      ))) {
        state.failRule(const HexColor(), path, 'color', color, _messages);
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return CreateCategory(
      groupId: groupId is Undefined ? null : groupId as int?,
      name: name as String,
      iconKey: iconKey as String,
      color: color as String,
    );
  }

  @override
  CreateCategory? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
    String? name;
    String? iconKey;
    String? color;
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
      if ($reader.wordAt($p) == 0x654b6e6f6369222c &&
          $reader.wordAt($p + 3) == 0x3a2279654b6e6f63) {
        $p += 11;
      } else if ($reader.wordAt($p) == 0x4b6e6f636922202c &&
          $reader.wordAt($p + 5) == 0x203a2279654b6e6f) {
        $p += 13;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      iconKey = _read2($reader, state);
      $p = $reader.here;
      $last = 3;
      if ($reader.wordAt($p) == 0x22726f6c6f63222c &&
          $reader.wordAt($p + 1) == 0x3a22726f6c6f6322) {
        $p += 9;
      } else if ($reader.wordAt($p) == 0x726f6c6f6322202c &&
          $reader.wordAt($p + 3) == 0x203a22726f6c6f63) {
        $p += 11;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      color = _read3($reader, state);
      $p = $reader.here;
      $last = 4;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, groupId, name, iconKey, color);
    }
    return _readRest($reader, state, $last, $p, groupId, name, iconKey, color);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static CreateCategory? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    String? name,
    String? iconKey,
    String? color,
  ) {
    _$CreateCategoryDraft $o = _$CreateCategoryDraft()
      ..groupId = groupId
      ..name = name
      ..iconKey = iconKey
      ..color = color;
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
          if ($reader.wordAt($p) == 0x79654b6e6f636922 &&
              $reader.wordAt($p + 2) == 0x3a2279654b6e6f63) {
            int $at = $reader.spaceAt($p + 10);
            $reader.here = $at;
            $o.iconKey = _read2($reader, state);
            $p = $reader.here;
            $last = 3;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 3:
          if ($reader.wordAt($p) == 0x3a22726f6c6f6322) {
            int $at = $reader.spaceAt($p + 8);
            $reader.here = $at;
            $o.color = _read3($reader, state);
            $p = $reader.here;
            $last = 4;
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
        case 2:
          $o.iconKey = _read2($reader, state);
        case 3:
          $o.color = _read3($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.groupId, $o.name, $o.iconKey, $o.color);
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

  static String _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? iconKey;
    iconKey = state.string(
      $reader.filled(),
      path,
      'iconKey',
      _messages,
      trim: true,
    );
    if (iconKey == null || iconKey is Undefined) $reader.giveUp();

    return iconKey as String;
  }

  static String _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? color;
    color = state.string(
      $reader.filled(),
      path,
      'color',
      _messages,
      trim: true,
    );
    if (color == null || color is Undefined) $reader.giveUp();

    return color as String;
  }

  @pragma('vm:prefer-inline')
  static CreateCategory? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? name,
    Object? iconKey,
    Object? color,
  ) {
    const List<Object> path = <Object>[];
    if (name == null) $reader.giveUp();
    if (iconKey == null) $reader.giveUp();
    if (color == null) $reader.giveUp();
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
      if (!(name.runes.length >= 1 && name.runes.length <= 50)) {
        state.fail(
          path,
          'name',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          name,
          params: const <String, Object?>{'min': 1, 'max': 50},
          messages: _messages,
        );
      }
    }
    if (iconKey is String) {
      if (!(iconKey.runes.length >= 1 && iconKey.runes.length <= 50)) {
        state.fail(
          path,
          'iconKey',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          iconKey,
          params: const <String, Object?>{'min': 1, 'max': 50},
          messages: _messages,
        );
      }
    }
    if (color is String) {
      if (!(const HexColor().check(
        color,
        state.context(path, 'color', color),
      ))) {
        state.failRule(const HexColor(), path, 'color', color, _messages);
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return CreateCategory(
      groupId: groupId is Undefined ? null : groupId as int?,
      name: name as String,
      iconKey: iconKey as String,
      color: color as String,
    );
  }

  @override
  CreateCategory fromMap(Map<String, dynamic> map) {
    return CreateCategory(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      name: map['name'] as String,
      iconKey: map['iconKey'] as String,
      color: map['color'] as String,
    );
  }

  @override
  Map<String, dynamic> toMap(CreateCategory dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      'name': dto.name,
      'iconKey': dto.iconKey,
      'color': dto.color,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeCreateCategory(object as CreateCategory, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'CreateCategory',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'name': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 50,
          'description': 'Display name, e.g. "Coffee".',
        },
        'iconKey': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 50,
          'description': 'Icon key. One of: utensils, car, home, shopping-bag, heart-pulse, film, receipt, wallet, coffee, gift, plane, book, dumbbell, fuel, shirt, zap, tag.',
        },
        'color': <String, dynamic>{
          'type': 'string',
          'description': 'Hex color, e.g. "#3b82f6".',
        },
      },
      'required': <dynamic>['name', 'iconKey', 'color'],
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'color',
    ], const HexColor().toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [CreateCategory], as `toMap()` gives it.
void $writeCreateCategory(CreateCategory dto, JsonWriter writer) {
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
    writer.word(at, 0x4b6e6f6369222c22);
    writer.word(at + 8, 0x223a227965);
    at += 13;
    at = writer.putText(at, dto.iconKey);
    writer.word(at, 0x726f6c6f63222c22);
    writer.word(at + 8, 0x223a22);
    at += 11;
    at = writer.putText(at, dto.color);
    writer.word(at, 0x7d22);
    at += 2;
    writer.end(at);
    return;
  }
  writer.run(_$CreateCategoryDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$CreateCategoryDto._nameKey);
  writer.string(dto.name);
  writer.run(_$CreateCategoryDto._iconKeyKey);
  writer.string(dto.iconKey);
  writer.run(_$CreateCategoryDto._colorKey);
  writer.string(dto.color);
  writer.run(_$CreateCategoryDto._end);
}

/// The values of a [CreateCategory] while its JSON is read.
final class _$CreateCategoryDraft {
  Object? groupId = undefined;
  String? name;
  String? iconKey;
  String? color;
}

/// The checks, the converter and the JSON Schema of [UpdateCategory].
const DtoSchema<UpdateCategory> $UpdateCategoryDto = _$UpdateCategoryDto();

class _$UpdateCategoryDto extends DtoSchema<UpdateCategory>
    implements JsonObjectWriter, JsonObjectReader {
  const _$UpdateCategoryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'groupId',
    'id',
    'name',
    'iconKey',
    'color',
    'budget',
  ]);

  @override
  Type get type => UpdateCategory;

  @override
  String get name => 'UpdateCategory';

  @override
  bool get usesRequiredWhen => false;

  @override
  UpdateCategory? convert(Object? input, DtoState state, List<Object> path) {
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
    // iconKey: String?
    Object? iconKey = state.string(
      state.read(input, 'iconKey', emptyToNull: true),
      path,
      'iconKey',
      _messages,
      trim: true,
    );
    // color: String?
    Object? color = state.string(
      state.read(input, 'color', emptyToNull: true),
      path,
      'color',
      _messages,
      trim: true,
    );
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
      if (!(name.runes.length >= 1 && name.runes.length <= 50)) {
        state.fail(
          path,
          'name',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          name,
          params: const <String, Object?>{'min': 1, 'max': 50},
          messages: _messages,
        );
      }
    }
    if (iconKey is String) {
      if (!(iconKey.runes.length >= 1 && iconKey.runes.length <= 50)) {
        state.fail(
          path,
          'iconKey',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          iconKey,
          params: const <String, Object?>{'min': 1, 'max': 50},
          messages: _messages,
        );
      }
    }
    if (color is String) {
      if (!(const HexColor().check(
        color,
        state.context(path, 'color', color),
      ))) {
        state.failRule(const HexColor(), path, 'color', color, _messages);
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
    return UpdateCategory(
      groupId: groupId is Undefined ? null : groupId as int?,
      id: id is Undefined ? null : id as int?,
      name: name is Undefined ? null : name as String?,
      iconKey: iconKey is Undefined ? null : iconKey as String?,
      color: color is Undefined ? null : color as String?,
      budget: budget is Undefined
          ? const Maybe<num?>.missing()
          : Maybe<num?>(budget as num?),
    );
  }

  @override
  UpdateCategory? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
    Object? id = undefined;
    Object? name = undefined;
    Object? iconKey = undefined;
    Object? color = undefined;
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
        if ($reader.wordAt($p) == 0x654b6e6f6369222c &&
            $reader.wordAt($p + 3) == 0x3a2279654b6e6f63) {
          $p += 11;
        } else if ($reader.wordAt($p) == 0x4b6e6f636922202c &&
            $reader.wordAt($p + 5) == 0x203a2279654b6e6f) {
          $p += 13;
        }
        if ($p != $key) {
          $reader.here = $p;
          iconKey = _read3($reader, state);
          $p = $reader.here;
          $last = 4;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x22726f6c6f63222c &&
            $reader.wordAt($p + 1) == 0x3a22726f6c6f6322) {
          $p += 9;
        } else if ($reader.wordAt($p) == 0x726f6c6f6322202c &&
            $reader.wordAt($p + 3) == 0x203a22726f6c6f63) {
          $p += 11;
        }
        if ($p != $key) {
          $reader.here = $p;
          color = _read4($reader, state);
          $p = $reader.here;
          $last = 5;
        }
      }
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
          budget = _read5($reader, state);
          $p = $reader.here;
          $last = 6;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, groupId, id, name, iconKey, color, budget);
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      groupId,
      id,
      name,
      iconKey,
      color,
      budget,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static UpdateCategory? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    Object? id,
    Object? name,
    Object? iconKey,
    Object? color,
    Object? budget,
  ) {
    _$UpdateCategoryDraft $o = _$UpdateCategoryDraft()
      ..groupId = groupId
      ..id = id
      ..name = name
      ..iconKey = iconKey
      ..color = color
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
          if ($reader.wordAt($p) == 0x79654b6e6f636922 &&
              $reader.wordAt($p + 2) == 0x3a2279654b6e6f63) {
            int $at = $reader.spaceAt($p + 10);
            $reader.here = $at;
            $o.iconKey = _read3($reader, state);
            $p = $reader.here;
            $last = 4;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 4:
          if ($reader.wordAt($p) == 0x3a22726f6c6f6322) {
            int $at = $reader.spaceAt($p + 8);
            $reader.here = $at;
            $o.color = _read4($reader, state);
            $p = $reader.here;
            $last = 5;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 5:
          if ($reader.wordAt($p) == 0x2274656764756222 &&
              $reader.wordAt($p + 1) == 0x3a22746567647562) {
            int $at = $reader.spaceAt($p + 9);
            $reader.here = $at;
            $o.budget = _read5($reader, state);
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
          $o.groupId = _read0($reader, state);
        case 1:
          $o.id = _read1($reader, state);
        case 2:
          $o.name = _read2($reader, state);
        case 3:
          $o.iconKey = _read3($reader, state);
        case 4:
          $o.color = _read4($reader, state);
        case 5:
          $o.budget = _read5($reader, state);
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
      $o.id,
      $o.name,
      $o.iconKey,
      $o.color,
      $o.budget,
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
    Object? iconKey;
    iconKey = state.string(
      $reader.filled(),
      path,
      'iconKey',
      _messages,
      trim: true,
    );

    return iconKey;
  }

  static Object? _read4(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? color;
    color = state.string(
      $reader.filled(),
      path,
      'color',
      _messages,
      trim: true,
    );

    return color;
  }

  static Object? _read5(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? budget;
    budget = state.number($reader.number(), path, 'budget', _messages);

    return budget;
  }

  @pragma('vm:prefer-inline')
  static UpdateCategory? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? id,
    Object? name,
    Object? iconKey,
    Object? color,
    Object? budget,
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
      if (!(name.runes.length >= 1 && name.runes.length <= 50)) {
        state.fail(
          path,
          'name',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          name,
          params: const <String, Object?>{'min': 1, 'max': 50},
          messages: _messages,
        );
      }
    }
    if (iconKey is String) {
      if (!(iconKey.runes.length >= 1 && iconKey.runes.length <= 50)) {
        state.fail(
          path,
          'iconKey',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          iconKey,
          params: const <String, Object?>{'min': 1, 'max': 50},
          messages: _messages,
        );
      }
    }
    if (color is String) {
      if (!(const HexColor().check(
        color,
        state.context(path, 'color', color),
      ))) {
        state.failRule(const HexColor(), path, 'color', color, _messages);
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
    return UpdateCategory(
      groupId: groupId is Undefined ? null : groupId as int?,
      id: id is Undefined ? null : id as int?,
      name: name is Undefined ? null : name as String?,
      iconKey: iconKey is Undefined ? null : iconKey as String?,
      color: color is Undefined ? null : color as String?,
      budget: budget is Undefined
          ? const Maybe<num?>.missing()
          : Maybe<num?>(budget as num?),
    );
  }

  @override
  UpdateCategory fromMap(Map<String, dynamic> map) {
    return UpdateCategory(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      id: map['id'] == null ? null : ((map['id'] as num).toInt()),
      name: map['name'] == null ? null : (map['name'] as String),
      iconKey: map['iconKey'] == null ? null : (map['iconKey'] as String),
      color: map['color'] == null ? null : (map['color'] as String),
      budget: map.containsKey('budget')
          ? Maybe<num?>(map['budget'] == null ? null : (map['budget'] as num))
          : const Maybe<num?>.missing(),
    );
  }

  @override
  Map<String, dynamic> toMap(UpdateCategory dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      'id': dto.id,
      'name': dto.name,
      'iconKey': dto.iconKey,
      'color': dto.color,
      if (dto.budget case Maybe<num?>(isPresent: true, value: num? budget))
        'budget': budget,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeUpdateCategory(object as UpdateCategory, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'UpdateCategory',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'id': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Category ID (see list_categories). ID of the item (see the matching list tool). Needed by the MCP tools; HTTP takes it from the URL.',
        },
        'name': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'minLength': 1,
          'maxLength': 50,
          'description': 'New display name.',
        },
        'iconKey': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'minLength': 1,
          'maxLength': 50,
          'description': 'New icon key. Icon key. One of: utensils, car, home, shopping-bag, heart-pulse, film, receipt, wallet, coffee, gift, plane, book, dumbbell, fuel, shirt, zap, tag.',
        },
        'color': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'description': 'New color. Hex color, e.g. "#3b82f6".',
        },
        'budget': <String, dynamic>{
          'type': <dynamic>['number', 'null'],
          'minimum': 0,
          'maximum': 1000000000,
          'description': 'Monthly budget for this category in dollars. Pass null to clear it.',
        },
      },
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'color',
    ], const HexColor().toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [UpdateCategory], as `toMap()` gives it.
void $writeUpdateCategory(UpdateCategory dto, JsonWriter writer) {
  writer.startObject();
  writer.key('groupId');
  writer.integer(dto.groupId);
  writer.key('id');
  writer.integer(dto.id);
  writer.key('name');
  writer.string(dto.name);
  writer.key('iconKey');
  writer.string(dto.iconKey);
  writer.key('color');
  writer.string(dto.color);
  if (dto.budget case Maybe<num?>(isPresent: true, value: num? budget)) {
    writer.key('budget');
    writer.value(budget);
  }
  writer.endObject();
}

/// The values of a [UpdateCategory] while its JSON is read.
final class _$UpdateCategoryDraft {
  Object? groupId = undefined;
  Object? id = undefined;
  Object? name = undefined;
  Object? iconKey = undefined;
  Object? color = undefined;
  Object? budget = undefined;
}
