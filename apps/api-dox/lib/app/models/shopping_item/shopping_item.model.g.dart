// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_item.model.dart';

// **************************************************************************
// Generator: DoxModelBuilder
// **************************************************************************

// ignore_for_file: always_specify_types

class ShoppingItemGenerator extends Model<ShoppingItem>
    implements JsonWritable, JsonReadable {
  @override
  String get primaryKey => 'id';

  @override
  Map<String, dynamic> get timestampsColumn => const <String, dynamic>{
    'created_at': null,
    'updated_at': null,
  };

  @override
  String get tableName => 'shopping_items';

  int? get id => tempIdValue as int?;

  set id(int? val) => tempIdValue = val;

  ShoppingItem query() => ShoppingItem();

  @override
  bool get readsRowDates => true;

  @override
  List<String> get tableColumns => const <String>[
    'id',
    'group_id',
    'name',
    'done_at',
    'created_by_user_id',
    'created_at',
    'updated_at',
  ];

  @override
  List<String> get preloadList => const <String>[];

  @override
  Map<String, Function> get relationsResultMatcher =>
      const <String, Function>{};

  @override
  Map<String, Function> get relationsQueryMatcher => const <String, Function>{};

  static const _doneAtCast = TimestampText();
  static const _createdAtTextCast = TimestampText();
  static const _updatedAtTextCast = TimestampText();

  @override
  ShoppingItem fromMap(Map<String, dynamic> m) => ShoppingItem()
    ..id = m['id'] as int?
    ..groupId = m['group_id'] as int
    ..name = switch (m['name']) {
      String v => v,
      num v => '$v',
      Object? v => v as String,
    }
    ..doneAt = _doneAtCast.get(m['done_at'])
    ..createdByUserId = m['created_by_user_id'] as int?
    ..createdAtText = _createdAtTextCast.get(m['created_at']) as String
    ..updatedAtText = _updatedAtTextCast.get(m['updated_at']) as String;
  @override
  Map<String, dynamic> columnsToMap() {
    ShoppingItem instance = this as ShoppingItem;
    Map<String, dynamic> map = <String, dynamic>{
      'id': instance.id,
      'group_id': instance.groupId,
      'name': instance.name,
      'done_at': _doneAtCast.set(instance.doneAt),
      'created_by_user_id': instance.createdByUserId,
      'created_at': _createdAtTextCast.set(instance.createdAtText),
      'updated_at': _updatedAtTextCast.set(instance.updatedAtText),
    };

    return map;
  }

  @override
  dynamic $columnValue(String column) {
    ShoppingItem instance = this as ShoppingItem;
    switch (column) {
      case 'id':
        return instance.id;
      case 'group_id':
        return instance.groupId;
      case 'name':
        return instance.name;
      case 'done_at':
        return _doneAtCast.set(instance.doneAt);
      case 'created_by_user_id':
        return instance.createdByUserId;
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return super.$columnValue(column);
  }

  @override
  Map<String, dynamic> convertToMap(dynamic i) {
    ShoppingItem instance = i as ShoppingItem;
    Map<String, dynamic> map = instance.columnsToMap();

    return map;
  }

  @override
  Map<String, Type> get $decimalColumns => const <String, Type>{'name': String};

  @override
  bool setColumnValue(String column, dynamic value) {
    ShoppingItem instance = this as ShoppingItem;
    switch (column) {
      case 'id':
        if (value is! int?) return false;
        instance.id = value;
        return true;
      case 'group_id':
        if (value is! int) return false;
        instance.groupId = value;
        return true;
      case 'name':
        if (value is num) value = '$value';
        if (value is! String) return false;
        instance.name = value;
        return true;
      case 'done_at':
        if (value is! String?) return false;
        instance.doneAt = value;
        return true;
      case 'created_by_user_id':
        if (value is! int?) return false;
        instance.createdByUserId = value;
        return true;
      case 'created_at':
        if (value is! String) return false;
        instance.createdAtText = value;
        return true;
      case 'updated_at':
        if (value is! String) return false;
        instance.updatedAtText = value;
        return true;
    }
    return false;
  }

  @override
  bool $copyColumnsFrom(Model<ShoppingItem> other) {
    ShoppingItem o = other as ShoppingItem;
    (this as ShoppingItem)
      ..id = o.id
      ..groupId = o.groupId
      ..name = o.name
      ..doneAt = o.doneAt
      ..createdByUserId = o.createdByUserId
      ..createdAtText = o.createdAtText
      ..updatedAtText = o.updatedAtText;
    return true;
  }

  @override
  void writeJson(JsonWriter w) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != ShoppingItem) {
      w.value(toJson());
      return;
    }
    bool all = hide.isEmpty;
    ShoppingItem instance = this as ShoppingItem;
    w.startObject();
    if (all || !hide.contains('id')) {
      w.key('id');
      w.integer(instance.id);
    }
    if (all || !hide.contains('group_id')) {
      w.key('group_id');
      w.integer(instance.groupId);
    }
    if (all || !hide.contains('name')) {
      w.key('name');
      w.string(instance.name);
    }
    if (all || !hide.contains('done_at')) {
      w.key('done_at');
      w.value(_doneAtCast.set(instance.doneAt));
    }
    if (all || !hide.contains('created_by_user_id')) {
      w.key('created_by_user_id');
      w.integer(instance.createdByUserId);
    }
    if (all || !hide.contains('created_at')) {
      w.key('created_at');
      w.value(_createdAtTextCast.set(instance.createdAtText));
    }
    if (all || !hide.contains('updated_at')) {
      w.key('updated_at');
      w.value(_updatedAtTextCast.set(instance.updatedAtText));
    }
    w.endObject();
  }

  @override
  Object? readJson(String key, Object? missing) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != ShoppingItem || hide.contains(key)) {
      return missing;
    }
    ShoppingItem instance = this as ShoppingItem;
    switch (key) {
      case 'id':
        return instance.id;
      case 'group_id':
        return instance.groupId;
      case 'name':
        return instance.name;
      case 'done_at':
        return _doneAtCast.set(instance.doneAt);
      case 'created_by_user_id':
        return instance.createdByUserId;
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return missing;
  }
}
