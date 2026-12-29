// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.model.dart';

// **************************************************************************
// Generator: DoxModelBuilder
// **************************************************************************

// ignore_for_file: always_specify_types

class UserGenerator extends Model<User> implements JsonWritable, JsonReadable {
  @override
  String get primaryKey => 'id';

  @override
  Map<String, dynamic> get timestampsColumn => const <String, dynamic>{
    'created_at': null,
    'updated_at': null,
  };

  @override
  String get tableName => 'users';

  int? get id => tempIdValue as int?;

  set id(int? val) => tempIdValue = val;

  User query() => User();

  @override
  bool get readsRowDates => true;

  @override
  List<String> get tableColumns => const <String>[
    'id',
    'firebase_uid',
    'email',
    'display_name',
    'photo_url',
    'totp_secret',
    'totp_enabled',
    'account_order',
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

  static const _totpEnabledCast = BoolCast();
  static const _createdAtTextCast = TimestampText();
  static const _updatedAtTextCast = TimestampText();

  @override
  User fromMap(Map<String, dynamic> m) => User()
    ..id = m['id'] as int?
    ..firebaseUid = switch (m['firebase_uid']) {
      String v => v,
      num v => '$v',
      Object? v => v as String,
    }
    ..email = switch (m['email']) {
      String v => v,
      num v => '$v',
      Object? v => v as String,
    }
    ..displayName = switch (m['display_name']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..photoUrl = switch (m['photo_url']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..totpSecret = switch (m['totp_secret']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..totpEnabled = _totpEnabledCast.get(m['totp_enabled'])
    ..accountOrder = switch (m['account_order']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..createdAtText = _createdAtTextCast.get(m['created_at']) as String
    ..updatedAtText = _updatedAtTextCast.get(m['updated_at']) as String;
  @override
  Map<String, dynamic> columnsToMap() {
    User instance = this as User;
    Map<String, dynamic> map = <String, dynamic>{
      'id': instance.id,
      'firebase_uid': instance.firebaseUid,
      'email': instance.email,
      'display_name': instance.displayName,
      'photo_url': instance.photoUrl,
      'totp_secret': instance.totpSecret,
      'totp_enabled': _totpEnabledCast.set(instance.totpEnabled),
      'account_order': instance.accountOrder,
      'created_at': _createdAtTextCast.set(instance.createdAtText),
      'updated_at': _updatedAtTextCast.set(instance.updatedAtText),
    };

    return map;
  }

  @override
  dynamic $columnValue(String column) {
    User instance = this as User;
    switch (column) {
      case 'id':
        return instance.id;
      case 'firebase_uid':
        return instance.firebaseUid;
      case 'email':
        return instance.email;
      case 'display_name':
        return instance.displayName;
      case 'photo_url':
        return instance.photoUrl;
      case 'totp_secret':
        return instance.totpSecret;
      case 'totp_enabled':
        return _totpEnabledCast.set(instance.totpEnabled);
      case 'account_order':
        return instance.accountOrder;
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return super.$columnValue(column);
  }

  @override
  Map<String, dynamic> convertToMap(dynamic i) {
    User instance = i as User;
    Map<String, dynamic> map = instance.columnsToMap();

    return map;
  }

  @override
  Map<String, Type> get $decimalColumns => const <String, Type>{
    'firebase_uid': String,
    'email': String,
    'display_name': String,
    'photo_url': String,
    'totp_secret': String,
    'account_order': String,
  };

  @override
  bool setColumnValue(String column, dynamic value) {
    User instance = this as User;
    switch (column) {
      case 'id':
        if (value is! int?) return false;
        instance.id = value;
        return true;
      case 'firebase_uid':
        if (value is num) value = '$value';
        if (value is! String) return false;
        instance.firebaseUid = value;
        return true;
      case 'email':
        if (value is num) value = '$value';
        if (value is! String) return false;
        instance.email = value;
        return true;
      case 'display_name':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.displayName = value;
        return true;
      case 'photo_url':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.photoUrl = value;
        return true;
      case 'totp_secret':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.totpSecret = value;
        return true;
      case 'totp_enabled':
        if (value is! bool?) return false;
        instance.totpEnabled = value;
        return true;
      case 'account_order':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.accountOrder = value;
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
  bool $copyColumnsFrom(Model<User> other) {
    User o = other as User;
    (this as User)
      ..id = o.id
      ..firebaseUid = o.firebaseUid
      ..email = o.email
      ..displayName = o.displayName
      ..photoUrl = o.photoUrl
      ..totpSecret = o.totpSecret
      ..totpEnabled = o.totpEnabled
      ..accountOrder = o.accountOrder
      ..createdAtText = o.createdAtText
      ..updatedAtText = o.updatedAtText;
    return true;
  }

  @override
  void writeJson(JsonWriter w) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != User) {
      w.value(toJson());
      return;
    }
    bool all = hide.isEmpty;
    User instance = this as User;
    w.startObject();
    if (all || !hide.contains('id')) {
      w.key('id');
      w.integer(instance.id);
    }
    if (all || !hide.contains('firebase_uid')) {
      w.key('firebase_uid');
      w.string(instance.firebaseUid);
    }
    if (all || !hide.contains('email')) {
      w.key('email');
      w.string(instance.email);
    }
    if (all || !hide.contains('display_name')) {
      w.key('display_name');
      w.string(instance.displayName);
    }
    if (all || !hide.contains('photo_url')) {
      w.key('photo_url');
      w.string(instance.photoUrl);
    }
    if (all || !hide.contains('totp_secret')) {
      w.key('totp_secret');
      w.string(instance.totpSecret);
    }
    if (all || !hide.contains('totp_enabled')) {
      w.key('totp_enabled');
      w.value(_totpEnabledCast.set(instance.totpEnabled));
    }
    if (all || !hide.contains('account_order')) {
      w.key('account_order');
      w.string(instance.accountOrder);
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
    if (hide == null || runtimeType != User || hide.contains(key)) {
      return missing;
    }
    User instance = this as User;
    switch (key) {
      case 'id':
        return instance.id;
      case 'firebase_uid':
        return instance.firebaseUid;
      case 'email':
        return instance.email;
      case 'display_name':
        return instance.displayName;
      case 'photo_url':
        return instance.photoUrl;
      case 'totp_secret':
        return instance.totpSecret;
      case 'totp_enabled':
        return _totpEnabledCast.set(instance.totpEnabled);
      case 'account_order':
        return instance.accountOrder;
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return missing;
  }
}
