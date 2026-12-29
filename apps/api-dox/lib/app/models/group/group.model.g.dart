// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group.model.dart';

// **************************************************************************
// Generator: DoxModelBuilder
// **************************************************************************

// ignore_for_file: always_specify_types

class GroupGenerator extends Model<Group>
    implements JsonWritable, JsonReadable {
  @override
  String get primaryKey => 'id';

  @override
  Map<String, dynamic> get timestampsColumn => const <String, dynamic>{
    'created_at': null,
    'updated_at': null,
  };

  @override
  String get tableName => 'groups';

  int? get id => tempIdValue as int?;

  set id(int? val) => tempIdValue = val;

  Group query() => Group();

  @override
  bool get readsRowDates => true;

  @override
  List<String> get tableColumns => const <String>[
    'id',
    'name',
    'currency',
    'created_by_user_id',
    'split_enabled',
    'kind',
    'trip_start',
    'trip_days',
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

  static const _splitEnabledCast = BoolCast();
  static const _createdAtTextCast = TimestampText();
  static const _updatedAtTextCast = TimestampText();

  @override
  Group fromMap(Map<String, dynamic> m) => Group()
    ..id = m['id'] as int?
    ..name = switch (m['name']) {
      String v => v,
      num v => '$v',
      Object? v => v as String,
    }
    ..currency = switch (m['currency']) {
      String v => v,
      num v => '$v',
      Object? v => v as String,
    }
    ..createdByUserId = m['created_by_user_id'] as int?
    ..splitEnabled = _splitEnabledCast.get(m['split_enabled'])
    ..kind = switch (m['kind']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..tripStart = switch (m['trip_start']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..tripDays = m['trip_days'] as int?
    ..createdAtText = _createdAtTextCast.get(m['created_at']) as String
    ..updatedAtText = _updatedAtTextCast.get(m['updated_at']) as String;
  @override
  Map<String, dynamic> columnsToMap() {
    Group instance = this as Group;
    Map<String, dynamic> map = <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'currency': instance.currency,
      'created_by_user_id': instance.createdByUserId,
      'split_enabled': _splitEnabledCast.set(instance.splitEnabled),
      'kind': instance.kind,
      'trip_start': instance.tripStart,
      'trip_days': instance.tripDays,
      'created_at': _createdAtTextCast.set(instance.createdAtText),
      'updated_at': _updatedAtTextCast.set(instance.updatedAtText),
    };

    return map;
  }

  @override
  dynamic $columnValue(String column) {
    Group instance = this as Group;
    switch (column) {
      case 'id':
        return instance.id;
      case 'name':
        return instance.name;
      case 'currency':
        return instance.currency;
      case 'created_by_user_id':
        return instance.createdByUserId;
      case 'split_enabled':
        return _splitEnabledCast.set(instance.splitEnabled);
      case 'kind':
        return instance.kind;
      case 'trip_start':
        return instance.tripStart;
      case 'trip_days':
        return instance.tripDays;
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return super.$columnValue(column);
  }

  @override
  Map<String, dynamic> convertToMap(dynamic i) {
    Group instance = i as Group;
    Map<String, dynamic> map = instance.columnsToMap();

    return map;
  }

  @override
  Map<String, Type> get $decimalColumns => const <String, Type>{
    'name': String,
    'currency': String,
    'kind': String,
    'trip_start': String,
  };

  @override
  bool setColumnValue(String column, dynamic value) {
    Group instance = this as Group;
    switch (column) {
      case 'id':
        if (value is! int?) return false;
        instance.id = value;
        return true;
      case 'name':
        if (value is num) value = '$value';
        if (value is! String) return false;
        instance.name = value;
        return true;
      case 'currency':
        if (value is num) value = '$value';
        if (value is! String) return false;
        instance.currency = value;
        return true;
      case 'created_by_user_id':
        if (value is! int?) return false;
        instance.createdByUserId = value;
        return true;
      case 'split_enabled':
        if (value is! bool?) return false;
        instance.splitEnabled = value;
        return true;
      case 'kind':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.kind = value;
        return true;
      case 'trip_start':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.tripStart = value;
        return true;
      case 'trip_days':
        if (value is! int?) return false;
        instance.tripDays = value;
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
  bool $copyColumnsFrom(Model<Group> other) {
    Group o = other as Group;
    (this as Group)
      ..id = o.id
      ..name = o.name
      ..currency = o.currency
      ..createdByUserId = o.createdByUserId
      ..splitEnabled = o.splitEnabled
      ..kind = o.kind
      ..tripStart = o.tripStart
      ..tripDays = o.tripDays
      ..createdAtText = o.createdAtText
      ..updatedAtText = o.updatedAtText;
    return true;
  }

  @override
  void writeJson(JsonWriter w) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != Group) {
      w.value(toJson());
      return;
    }
    bool all = hide.isEmpty;
    Group instance = this as Group;
    w.startObject();
    if (all || !hide.contains('id')) {
      w.key('id');
      w.integer(instance.id);
    }
    if (all || !hide.contains('name')) {
      w.key('name');
      w.string(instance.name);
    }
    if (all || !hide.contains('currency')) {
      w.key('currency');
      w.string(instance.currency);
    }
    if (all || !hide.contains('created_by_user_id')) {
      w.key('created_by_user_id');
      w.integer(instance.createdByUserId);
    }
    if (all || !hide.contains('split_enabled')) {
      w.key('split_enabled');
      w.value(_splitEnabledCast.set(instance.splitEnabled));
    }
    if (all || !hide.contains('kind')) {
      w.key('kind');
      w.string(instance.kind);
    }
    if (all || !hide.contains('trip_start')) {
      w.key('trip_start');
      w.string(instance.tripStart);
    }
    if (all || !hide.contains('trip_days')) {
      w.key('trip_days');
      w.integer(instance.tripDays);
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
    if (hide == null || runtimeType != Group || hide.contains(key)) {
      return missing;
    }
    Group instance = this as Group;
    switch (key) {
      case 'id':
        return instance.id;
      case 'name':
        return instance.name;
      case 'currency':
        return instance.currency;
      case 'created_by_user_id':
        return instance.createdByUserId;
      case 'split_enabled':
        return _splitEnabledCast.set(instance.splitEnabled);
      case 'kind':
        return instance.kind;
      case 'trip_start':
        return instance.tripStart;
      case 'trip_days':
        return instance.tripDays;
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return missing;
  }
}
