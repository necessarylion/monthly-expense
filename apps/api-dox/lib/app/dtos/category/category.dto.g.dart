// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CreateCategory].
const DtoSchema<CreateCategory> $CreateCategoryDto = _$CreateCategoryDto();

class _$CreateCategoryDto extends DtoSchema<CreateCategory>
    implements JsonObjectWriter {
  const _$CreateCategoryDto();

  static const Map<String, String> _messages = <String, String>{};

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

/// The checks, the converter and the JSON Schema of [UpdateCategory].
const DtoSchema<UpdateCategory> $UpdateCategoryDto = _$UpdateCategoryDto();

class _$UpdateCategoryDto extends DtoSchema<UpdateCategory>
    implements JsonObjectWriter {
  const _$UpdateCategoryDto();

  static const Map<String, String> _messages = <String, String>{};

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
