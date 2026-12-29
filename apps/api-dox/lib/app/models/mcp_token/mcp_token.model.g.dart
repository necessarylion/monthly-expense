// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mcp_token.model.dart';

// **************************************************************************
// Generator: DoxModelBuilder
// **************************************************************************

// ignore_for_file: always_specify_types

class McpTokenGenerator extends Model<McpToken>
    implements JsonWritable, JsonReadable {
  @override
  String get primaryKey => 'id';

  @override
  Map<String, dynamic> get timestampsColumn => const <String, dynamic>{
    'created_at': null,
    'updated_at': null,
  };

  @override
  String get tableName => 'mcp_tokens';

  int? get id => tempIdValue as int?;

  set id(int? val) => tempIdValue = val;

  McpToken query() => McpToken();

  @override
  bool get readsRowDates => true;

  @override
  List<String> get tableColumns => const <String>[
    'id',
    'user_id',
    'name',
    'token_hash',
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
  McpToken fromMap(Map<String, dynamic> m) => McpToken()
    ..id = m['id'] as int?
    ..userId = m['user_id'] as int
    ..name = switch (m['name']) {
      String v => v,
      num v => '$v',
      Object? v => v as String,
    }
    ..tokenHash = switch (m['token_hash']) {
      String v => v,
      num v => '$v',
      Object? v => v as String,
    }
    ..lastUsedAt = _lastUsedAtCast.get(m['last_used_at'])
    ..createdAtText = _createdAtTextCast.get(m['created_at']) as String
    ..updatedAtText = _updatedAtTextCast.get(m['updated_at']) as String;
  @override
  Map<String, dynamic> columnsToMap() {
    McpToken instance = this as McpToken;
    Map<String, dynamic> map = <String, dynamic>{
      'id': instance.id,
      'user_id': instance.userId,
      'name': instance.name,
      'token_hash': instance.tokenHash,
      'last_used_at': _lastUsedAtCast.set(instance.lastUsedAt),
      'created_at': _createdAtTextCast.set(instance.createdAtText),
      'updated_at': _updatedAtTextCast.set(instance.updatedAtText),
    };

    return map;
  }

  @override
  dynamic $columnValue(String column) {
    McpToken instance = this as McpToken;
    switch (column) {
      case 'id':
        return instance.id;
      case 'user_id':
        return instance.userId;
      case 'name':
        return instance.name;
      case 'token_hash':
        return instance.tokenHash;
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
    McpToken instance = i as McpToken;
    Map<String, dynamic> map = instance.columnsToMap();

    return map;
  }

  @override
  Map<String, Type> get $decimalColumns => const <String, Type>{
    'name': String,
    'token_hash': String,
  };

  @override
  bool setColumnValue(String column, dynamic value) {
    McpToken instance = this as McpToken;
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
      case 'token_hash':
        if (value is num) value = '$value';
        if (value is! String) return false;
        instance.tokenHash = value;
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
  bool $copyColumnsFrom(Model<McpToken> other) {
    McpToken o = other as McpToken;
    (this as McpToken)
      ..id = o.id
      ..userId = o.userId
      ..name = o.name
      ..tokenHash = o.tokenHash
      ..lastUsedAt = o.lastUsedAt
      ..createdAtText = o.createdAtText
      ..updatedAtText = o.updatedAtText;
    return true;
  }

  @override
  void writeJson(JsonWriter w) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != McpToken) {
      w.value(toJson());
      return;
    }
    bool all = hide.isEmpty;
    McpToken instance = this as McpToken;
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
    if (all || !hide.contains('token_hash')) {
      w.key('token_hash');
      w.string(instance.tokenHash);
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
    if (hide == null || runtimeType != McpToken || hide.contains(key)) {
      return missing;
    }
    McpToken instance = this as McpToken;
    switch (key) {
      case 'id':
        return instance.id;
      case 'user_id':
        return instance.userId;
      case 'name':
        return instance.name;
      case 'token_hash':
        return instance.tokenHash;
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
