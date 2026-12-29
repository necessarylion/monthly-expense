// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_expense.model.dart';

// **************************************************************************
// Generator: DoxModelBuilder
// **************************************************************************

// ignore_for_file: always_specify_types

class RecurringExpenseGenerator extends Model<RecurringExpense>
    implements JsonWritable, JsonReadable {
  @override
  String get primaryKey => 'id';

  @override
  Map<String, dynamic> get timestampsColumn => const <String, dynamic>{
    'created_at': null,
    'updated_at': null,
  };

  @override
  String get tableName => 'recurring_expenses';

  int? get id => tempIdValue as int?;

  set id(int? val) => tempIdValue = val;

  RecurringExpense query() => RecurringExpense();

  @override
  bool get readsRowDates => true;

  @override
  List<String> get tableColumns => const <String>[
    'id',
    'group_id',
    'created_by_user_id',
    'category_id',
    'account_id',
    'amount_cents',
    'note',
    'day_of_month',
    'next_on',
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

  static const _nextOnCast = DateText();
  static const _createdAtTextCast = TimestampText();
  static const _updatedAtTextCast = TimestampText();

  @override
  RecurringExpense fromMap(Map<String, dynamic> m) => RecurringExpense()
    ..id = m['id'] as int?
    ..groupId = m['group_id'] as int
    ..createdByUserId = m['created_by_user_id'] as int?
    ..categoryId = m['category_id'] as int?
    ..accountId = m['account_id'] as int?
    ..amountCents = m['amount_cents'] as int
    ..note = switch (m['note']) {
      String v => v,
      null => null,
      num v => '$v',
      Object? v => v as String?,
    }
    ..dayOfMonth = m['day_of_month'] as int
    ..nextOn = _nextOnCast.get(m['next_on']) as String
    ..createdAtText = _createdAtTextCast.get(m['created_at']) as String
    ..updatedAtText = _updatedAtTextCast.get(m['updated_at']) as String;
  @override
  Map<String, dynamic> columnsToMap() {
    RecurringExpense instance = this as RecurringExpense;
    Map<String, dynamic> map = <String, dynamic>{
      'id': instance.id,
      'group_id': instance.groupId,
      'created_by_user_id': instance.createdByUserId,
      'category_id': instance.categoryId,
      'account_id': instance.accountId,
      'amount_cents': instance.amountCents,
      'note': instance.note,
      'day_of_month': instance.dayOfMonth,
      'next_on': _nextOnCast.set(instance.nextOn),
      'created_at': _createdAtTextCast.set(instance.createdAtText),
      'updated_at': _updatedAtTextCast.set(instance.updatedAtText),
    };

    return map;
  }

  @override
  dynamic $columnValue(String column) {
    RecurringExpense instance = this as RecurringExpense;
    switch (column) {
      case 'id':
        return instance.id;
      case 'group_id':
        return instance.groupId;
      case 'created_by_user_id':
        return instance.createdByUserId;
      case 'category_id':
        return instance.categoryId;
      case 'account_id':
        return instance.accountId;
      case 'amount_cents':
        return instance.amountCents;
      case 'note':
        return instance.note;
      case 'day_of_month':
        return instance.dayOfMonth;
      case 'next_on':
        return _nextOnCast.set(instance.nextOn);
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return super.$columnValue(column);
  }

  @override
  Map<String, dynamic> convertToMap(dynamic i) {
    RecurringExpense instance = i as RecurringExpense;
    Map<String, dynamic> map = instance.columnsToMap();

    return map;
  }

  @override
  Map<String, Type> get $decimalColumns => const <String, Type>{'note': String};

  @override
  bool setColumnValue(String column, dynamic value) {
    RecurringExpense instance = this as RecurringExpense;
    switch (column) {
      case 'id':
        if (value is! int?) return false;
        instance.id = value;
        return true;
      case 'group_id':
        if (value is! int) return false;
        instance.groupId = value;
        return true;
      case 'created_by_user_id':
        if (value is! int?) return false;
        instance.createdByUserId = value;
        return true;
      case 'category_id':
        if (value is! int?) return false;
        instance.categoryId = value;
        return true;
      case 'account_id':
        if (value is! int?) return false;
        instance.accountId = value;
        return true;
      case 'amount_cents':
        if (value is! int) return false;
        instance.amountCents = value;
        return true;
      case 'note':
        if (value is num) value = '$value';
        if (value is! String?) return false;
        instance.note = value;
        return true;
      case 'day_of_month':
        if (value is! int) return false;
        instance.dayOfMonth = value;
        return true;
      case 'next_on':
        if (value is! String) return false;
        instance.nextOn = value;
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
  bool $copyColumnsFrom(Model<RecurringExpense> other) {
    RecurringExpense o = other as RecurringExpense;
    (this as RecurringExpense)
      ..id = o.id
      ..groupId = o.groupId
      ..createdByUserId = o.createdByUserId
      ..categoryId = o.categoryId
      ..accountId = o.accountId
      ..amountCents = o.amountCents
      ..note = o.note
      ..dayOfMonth = o.dayOfMonth
      ..nextOn = o.nextOn
      ..createdAtText = o.createdAtText
      ..updatedAtText = o.updatedAtText;
    return true;
  }

  @override
  void writeJson(JsonWriter w) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != RecurringExpense) {
      w.value(toJson());
      return;
    }
    bool all = hide.isEmpty;
    RecurringExpense instance = this as RecurringExpense;
    w.startObject();
    if (all || !hide.contains('id')) {
      w.key('id');
      w.integer(instance.id);
    }
    if (all || !hide.contains('group_id')) {
      w.key('group_id');
      w.integer(instance.groupId);
    }
    if (all || !hide.contains('created_by_user_id')) {
      w.key('created_by_user_id');
      w.integer(instance.createdByUserId);
    }
    if (all || !hide.contains('category_id')) {
      w.key('category_id');
      w.integer(instance.categoryId);
    }
    if (all || !hide.contains('account_id')) {
      w.key('account_id');
      w.integer(instance.accountId);
    }
    if (all || !hide.contains('amount_cents')) {
      w.key('amount_cents');
      w.integer(instance.amountCents);
    }
    if (all || !hide.contains('note')) {
      w.key('note');
      w.string(instance.note);
    }
    if (all || !hide.contains('day_of_month')) {
      w.key('day_of_month');
      w.integer(instance.dayOfMonth);
    }
    if (all || !hide.contains('next_on')) {
      w.key('next_on');
      w.value(_nextOnCast.set(instance.nextOn));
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
    if (hide == null || runtimeType != RecurringExpense || hide.contains(key)) {
      return missing;
    }
    RecurringExpense instance = this as RecurringExpense;
    switch (key) {
      case 'id':
        return instance.id;
      case 'group_id':
        return instance.groupId;
      case 'created_by_user_id':
        return instance.createdByUserId;
      case 'category_id':
        return instance.categoryId;
      case 'account_id':
        return instance.accountId;
      case 'amount_cents':
        return instance.amountCents;
      case 'note':
        return instance.note;
      case 'day_of_month':
        return instance.dayOfMonth;
      case 'next_on':
        return _nextOnCast.set(instance.nextOn);
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return missing;
  }
}
