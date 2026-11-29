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
    implements JsonObjectWriter {
  const _$CreateShoppingItemDto();

  static const Map<String, String> _messages = <String, String>{};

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
  writer.run(_$CreateShoppingItemDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$CreateShoppingItemDto._nameKey);
  writer.string(dto.name);
  writer.run(_$CreateShoppingItemDto._end);
}

/// The checks, the converter and the JSON Schema of [UpdateShoppingItem].
const DtoSchema<UpdateShoppingItem> $UpdateShoppingItemDto =
    _$UpdateShoppingItemDto();

class _$UpdateShoppingItemDto extends DtoSchema<UpdateShoppingItem>
    implements JsonObjectWriter {
  const _$UpdateShoppingItemDto();

  static const Map<String, String> _messages = <String, String>{};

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
