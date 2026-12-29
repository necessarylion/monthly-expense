// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.model.dart';

// **************************************************************************
// Generator: DoxModelBuilder
// **************************************************************************

// ignore_for_file: always_specify_types

class AccountGenerator extends Model<Account>
    implements JsonWritable, JsonReadable {
  @override
  String get primaryKey => 'id';

  @override
  Map<String, dynamic> get timestampsColumn => const <String, dynamic>{
    'created_at': null,
    'updated_at': null,
  };

  @override
  String get tableName => 'accounts';

  int? get id => tempIdValue as int?;

  set id(int? val) => tempIdValue = val;

  Account query() => Account();

  @override
  bool get readsRowDates => true;

  @override
  List<String> get tableColumns => const <String>[
    'id',
    'user_id',
    'name',
    'currency',
    'color',
    'include_in_total',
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

  static const _includeInTotalCast = BoolCast();
  static const _createdAtTextCast = TimestampText();
  static const _updatedAtTextCast = TimestampText();

  @override
  Account fromMap(Map<String, dynamic> m) => Account()
    ..id = m['id'] as int?
    ..userId = m['user_id'] as int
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
    ..color = switch (m['color']) {
      String v => v,
      num v => '$v',
      Object? v => v as String,
    }
    ..includeInTotal = _includeInTotalCast.get(m['include_in_total']) as bool
    ..createdAtText = _createdAtTextCast.get(m['created_at']) as String
    ..updatedAtText = _updatedAtTextCast.get(m['updated_at']) as String;
  @override
  Map<String, dynamic> columnsToMap() {
    Account instance = this as Account;
    Map<String, dynamic> map = <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'currency': instance.currency,
      'color': instance.color,
      'include_in_total': _includeInTotalCast.set(instance.includeInTotal),
      'created_at': _createdAtTextCast.set(instance.createdAtText),
      'updated_at': _updatedAtTextCast.set(instance.updatedAtText),
    };

    return map;
  }

  @override
  dynamic $columnValue(String column) {
    Account instance = this as Account;
    switch (column) {
      case 'id':
        return instance.id;
      case 'user_id':
        return instance.userId;
      case 'name':
        return instance.name;
      case 'currency':
        return instance.currency;
      case 'color':
        return instance.color;
      case 'include_in_total':
        return _includeInTotalCast.set(instance.includeInTotal);
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return super.$columnValue(column);
  }

  @override
  Map<String, dynamic> convertToMap(dynamic i) {
    Account instance = i as Account;
    Map<String, dynamic> map = instance.columnsToMap();

    return map;
  }

  @override
  Map<String, Type> get $decimalColumns => const <String, Type>{
    'name': String,
    'currency': String,
    'color': String,
  };

  @override
  bool setColumnValue(String column, dynamic value) {
    Account instance = this as Account;
    switch (column) {
      case 'id':
        if (value is! int?) return false;
        instance.id = value;
        return true;
      case 'user_id':
        if (value is! int) return false;
        instance.userId = value;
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
      case 'color':
        if (value is num) value = '$value';
        if (value is! String) return false;
        instance.color = value;
        return true;
      case 'include_in_total':
        if (value is! bool) return false;
        instance.includeInTotal = value;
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
  bool $copyColumnsFrom(Model<Account> other) {
    Account o = other as Account;
    (this as Account)
      ..id = o.id
      ..userId = o.userId
      ..name = o.name
      ..currency = o.currency
      ..color = o.color
      ..includeInTotal = o.includeInTotal
      ..createdAtText = o.createdAtText
      ..updatedAtText = o.updatedAtText;
    return true;
  }

  @override
  void writeJson(JsonWriter w) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != Account) {
      w.value(toJson());
      return;
    }
    bool all = hide.isEmpty;
    Account instance = this as Account;
    w.startObject();
    if (all || !hide.contains('id')) {
      w.key('id');
      w.integer(instance.id);
    }
    if (all || !hide.contains('user_id')) {
      w.key('user_id');
      w.integer(instance.userId);
    }
    if (all || !hide.contains('name')) {
      w.key('name');
      w.string(instance.name);
    }
    if (all || !hide.contains('currency')) {
      w.key('currency');
      w.string(instance.currency);
    }
    if (all || !hide.contains('color')) {
      w.key('color');
      w.string(instance.color);
    }
    if (all || !hide.contains('include_in_total')) {
      w.key('include_in_total');
      w.value(_includeInTotalCast.set(instance.includeInTotal));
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
    if (hide == null || runtimeType != Account || hide.contains(key)) {
      return missing;
    }
    Account instance = this as Account;
    switch (key) {
      case 'id':
        return instance.id;
      case 'user_id':
        return instance.userId;
      case 'name':
        return instance.name;
      case 'currency':
        return instance.currency;
      case 'color':
        return instance.color;
      case 'include_in_total':
        return _includeInTotalCast.set(instance.includeInTotal);
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return missing;
  }
}
