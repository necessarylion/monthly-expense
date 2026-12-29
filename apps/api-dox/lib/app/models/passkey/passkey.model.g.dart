// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey.model.dart';

// **************************************************************************
// Generator: DoxModelBuilder
// **************************************************************************

// ignore_for_file: always_specify_types

class PasskeyGenerator extends Model<Passkey>
    implements JsonWritable, JsonReadable {
  @override
  String get primaryKey => 'id';

  @override
  Map<String, dynamic> get timestampsColumn => const <String, dynamic>{
    'created_at': null,
    'updated_at': null,
  };

  @override
  String get tableName => 'passkeys';

  int? get id => tempIdValue as int?;

  set id(int? val) => tempIdValue = val;

  Passkey query() => Passkey();

  @override
  bool get readsRowDates => true;

  @override
  List<String> get tableColumns => const <String>[
    'id',
    'user_id',
    'credential_id',
    'public_key',
    'sign_count',
    'name',
    'last_used_at',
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

  static const _lastUsedAtCast = TimestampText();
  static const _createdAtTextCast = TimestampText();
  static const _updatedAtTextCast = TimestampText();

  @override
  Passkey fromMap(Map<String, dynamic> m) => Passkey()
    ..id = m['id'] as int?
    ..userId = m['user_id'] as int
    ..credentialId = switch (m['credential_id']) {
      String v => v,
      num v => '$v',
      Object? v => v as String,
    }
    ..publicKey = switch (m['public_key']) {
      String v => v,
      num v => '$v',
      Object? v => v as String,
    }
    ..signCount = m['sign_count'] as int
    ..name = switch (m['name']) {
      String v => v,
      num v => '$v',
      Object? v => v as String,
    }
    ..lastUsedAt = _lastUsedAtCast.get(m['last_used_at'])
    ..createdAtText = _createdAtTextCast.get(m['created_at']) as String
    ..updatedAtText = _updatedAtTextCast.get(m['updated_at']) as String;
  @override
  Map<String, dynamic> columnsToMap() {
    Passkey instance = this as Passkey;
    Map<String, dynamic> map = <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'credential_id': instance.credentialId,
      'public_key': instance.publicKey,
      'sign_count': instance.signCount,
      'name': instance.name,
      'last_used_at': _lastUsedAtCast.set(instance.lastUsedAt),
      'created_at': _createdAtTextCast.set(instance.createdAtText),
      'updated_at': _updatedAtTextCast.set(instance.updatedAtText),
    };

    return map;
  }

  @override
  dynamic $columnValue(String column) {
    Passkey instance = this as Passkey;
    switch (column) {
      case 'id':
        return instance.id;
      case 'user_id':
        return instance.userId;
      case 'credential_id':
        return instance.credentialId;
      case 'public_key':
        return instance.publicKey;
      case 'sign_count':
        return instance.signCount;
      case 'name':
        return instance.name;
      case 'last_used_at':
        return _lastUsedAtCast.set(instance.lastUsedAt);
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return super.$columnValue(column);
  }

  @override
  Map<String, dynamic> convertToMap(dynamic i) {
    Passkey instance = i as Passkey;
    Map<String, dynamic> map = instance.columnsToMap();

    return map;
  }

  @override
  Map<String, Type> get $decimalColumns => const <String, Type>{
    'credential_id': String,
    'public_key': String,
    'name': String,
  };

  @override
  bool setColumnValue(String column, dynamic value) {
    Passkey instance = this as Passkey;
    switch (column) {
      case 'id':
        if (value is! int?) return false;
        instance.id = value;
        return true;
      case 'user_id':
        if (value is! int) return false;
        instance.userId = value;
        return true;
      case 'credential_id':
        if (value is num) value = '$value';
        if (value is! String) return false;
        instance.credentialId = value;
        return true;
      case 'public_key':
        if (value is num) value = '$value';
        if (value is! String) return false;
        instance.publicKey = value;
        return true;
      case 'sign_count':
        if (value is! int) return false;
        instance.signCount = value;
        return true;
      case 'name':
        if (value is num) value = '$value';
        if (value is! String) return false;
        instance.name = value;
        return true;
      case 'last_used_at':
        if (value is! String?) return false;
        instance.lastUsedAt = value;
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
  bool $copyColumnsFrom(Model<Passkey> other) {
    Passkey o = other as Passkey;
    (this as Passkey)
      ..id = o.id
      ..userId = o.userId
      ..credentialId = o.credentialId
      ..publicKey = o.publicKey
      ..signCount = o.signCount
      ..name = o.name
      ..lastUsedAt = o.lastUsedAt
      ..createdAtText = o.createdAtText
      ..updatedAtText = o.updatedAtText;
    return true;
  }

  @override
  void writeJson(JsonWriter w) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != Passkey) {
      w.value(toJson());
      return;
    }
    bool all = hide.isEmpty;
    Passkey instance = this as Passkey;
    w.startObject();
    if (all || !hide.contains('id')) {
      w.key('id');
      w.integer(instance.id);
    }
    if (all || !hide.contains('user_id')) {
      w.key('user_id');
      w.integer(instance.userId);
    }
    if (all || !hide.contains('credential_id')) {
      w.key('credential_id');
      w.string(instance.credentialId);
    }
    if (all || !hide.contains('public_key')) {
      w.key('public_key');
      w.string(instance.publicKey);
    }
    if (all || !hide.contains('sign_count')) {
      w.key('sign_count');
      w.integer(instance.signCount);
    }
    if (all || !hide.contains('name')) {
      w.key('name');
      w.string(instance.name);
    }
    if (all || !hide.contains('last_used_at')) {
      w.key('last_used_at');
      w.value(_lastUsedAtCast.set(instance.lastUsedAt));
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
    if (hide == null || runtimeType != Passkey || hide.contains(key)) {
      return missing;
    }
    Passkey instance = this as Passkey;
    switch (key) {
      case 'id':
        return instance.id;
      case 'user_id':
        return instance.userId;
      case 'credential_id':
        return instance.credentialId;
      case 'public_key':
        return instance.publicKey;
      case 'sign_count':
        return instance.signCount;
      case 'name':
        return instance.name;
      case 'last_used_at':
        return _lastUsedAtCast.set(instance.lastUsedAt);
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return missing;
  }
}
