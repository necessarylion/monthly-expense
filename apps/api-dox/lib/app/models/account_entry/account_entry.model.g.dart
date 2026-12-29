// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_entry.model.dart';

// **************************************************************************
// Generator: DoxModelBuilder
// **************************************************************************

// ignore_for_file: always_specify_types

class AccountEntryGenerator extends Model<AccountEntry>
    implements JsonWritable, JsonReadable {
  @override
  String get primaryKey => 'id';

  @override
  Map<String, dynamic> get timestampsColumn => const <String, dynamic>{
    'created_at': null,
    'updated_at': null,
  };

  @override
  String get tableName => 'account_entries';

  int? get id => tempIdValue as int?;

  set id(int? val) => tempIdValue = val;

  AccountEntry query() => AccountEntry();

  @override
  bool get readsRowDates => true;

  @override
  List<String> get tableColumns => const <String>[
    'id',
    'account_id',
    'expense_id',
    'amount_cents',
    'occurred_on',
    'note',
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

  static const _occurredOnCast = DateText();
  static const _createdAtTextCast = TimestampText();
  static const _updatedAtTextCast = TimestampText();

  @override
  AccountEntry fromMap(Map<String, dynamic> m) => AccountEntry()
    ..id = m['id'] as int?
    ..accountId = m['account_id'] as int
    ..expenseId = m['expense_id'] as int?
    ..amountCents = m['amount_cents'] as int
    ..occurredOn = _occurredOnCast.get(m['occurred_on']) as String
    ..note = switch (m['note']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..createdAtText = _createdAtTextCast.get(m['created_at']) as String
    ..updatedAtText = _updatedAtTextCast.get(m['updated_at']) as String;
  @override
  Map<String, dynamic> columnsToMap() {
    AccountEntry instance = this as AccountEntry;
    Map<String, dynamic> map = <String, dynamic>{
      'id': instance.id,
      'account_id': instance.accountId,
      'expense_id': instance.expenseId,
      'amount_cents': instance.amountCents,
      'occurred_on': _occurredOnCast.set(instance.occurredOn),
      'note': instance.note,
      'created_at': _createdAtTextCast.set(instance.createdAtText),
      'updated_at': _updatedAtTextCast.set(instance.updatedAtText),
    };

    return map;
  }

  @override
  dynamic $columnValue(String column) {
    AccountEntry instance = this as AccountEntry;
    switch (column) {
      case 'id':
        return instance.id;
      case 'account_id':
        return instance.accountId;
      case 'expense_id':
        return instance.expenseId;
      case 'amount_cents':
        return instance.amountCents;
      case 'occurred_on':
        return _occurredOnCast.set(instance.occurredOn);
      case 'note':
        return instance.note;
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return super.$columnValue(column);
  }

  @override
  Map<String, dynamic> convertToMap(dynamic i) {
    AccountEntry instance = i as AccountEntry;
    Map<String, dynamic> map = instance.columnsToMap();

    return map;
  }

  @override
  Map<String, Type> get $decimalColumns => const <String, Type>{'note': String};

  @override
  bool setColumnValue(String column, dynamic value) {
    AccountEntry instance = this as AccountEntry;
    switch (column) {
      case 'id':
        if (value is! int?) return false;
        instance.id = value;
        return true;
      case 'account_id':
        if (value is! int) return false;
        instance.accountId = value;
        return true;
      case 'expense_id':
        if (value is! int?) return false;
        instance.expenseId = value;
        return true;
      case 'amount_cents':
        if (value is! int) return false;
        instance.amountCents = value;
        return true;
      case 'occurred_on':
        if (value is! String) return false;
        instance.occurredOn = value;
        return true;
      case 'note':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.note = value;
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
  bool $copyColumnsFrom(Model<AccountEntry> other) {
    AccountEntry o = other as AccountEntry;
    (this as AccountEntry)
      ..id = o.id
      ..accountId = o.accountId
      ..expenseId = o.expenseId
      ..amountCents = o.amountCents
      ..occurredOn = o.occurredOn
      ..note = o.note
      ..createdAtText = o.createdAtText
      ..updatedAtText = o.updatedAtText;
    return true;
  }

  @override
  void writeJson(JsonWriter w) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != AccountEntry) {
      w.value(toJson());
      return;
    }
    bool all = hide.isEmpty;
    AccountEntry instance = this as AccountEntry;
    w.startObject();
    if (all || !hide.contains('id')) {
      w.key('id');
      w.integer(instance.id);
    }
    if (all || !hide.contains('account_id')) {
      w.key('account_id');
      w.integer(instance.accountId);
    }
    if (all || !hide.contains('expense_id')) {
      w.key('expense_id');
      w.integer(instance.expenseId);
    }
    if (all || !hide.contains('amount_cents')) {
      w.key('amount_cents');
      w.integer(instance.amountCents);
    }
    if (all || !hide.contains('occurred_on')) {
      w.key('occurred_on');
      w.value(_occurredOnCast.set(instance.occurredOn));
    }
    if (all || !hide.contains('note')) {
      w.key('note');
      w.string(instance.note);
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
    if (hide == null || runtimeType != AccountEntry || hide.contains(key)) {
      return missing;
    }
    AccountEntry instance = this as AccountEntry;
    switch (key) {
      case 'id':
        return instance.id;
      case 'account_id':
        return instance.accountId;
      case 'expense_id':
        return instance.expenseId;
      case 'amount_cents':
        return instance.amountCents;
      case 'occurred_on':
        return _occurredOnCast.set(instance.occurredOn);
      case 'note':
        return instance.note;
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return missing;
  }
}
