// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_monthly_budget.model.dart';

// **************************************************************************
// Generator: DoxModelBuilder
// **************************************************************************

// ignore_for_file: always_specify_types

class GroupMonthlyBudgetGenerator extends Model<GroupMonthlyBudget>
    implements JsonWritable, JsonReadable {
  @override
  String get primaryKey => 'id';

  @override
  Map<String, dynamic> get timestampsColumn => const <String, dynamic>{
    'created_at': null,
    'updated_at': null,
  };

  @override
  String get tableName => 'group_monthly_budgets';

  int? get id => tempIdValue as int?;

  set id(int? val) => tempIdValue = val;

  GroupMonthlyBudget query() => GroupMonthlyBudget();

  @override
  bool get readsRowDates => true;

  @override
  List<String> get tableColumns => const <String>[
    'id',
    'group_id',
    'month_key',
    'budget_cents',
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

  static const _createdAtTextCast = TimestampText();
  static const _updatedAtTextCast = TimestampText();

  @override
  GroupMonthlyBudget fromMap(Map<String, dynamic> m) => GroupMonthlyBudget()
    ..id = m['id'] as int?
    ..groupId = m['group_id'] as int
    ..monthKey = switch (m['month_key']) {
      String v => v,
      num v => '$v',
      Object? v => v as String,
    }
    ..budgetCents = m['budget_cents'] as int
    ..createdAtText = _createdAtTextCast.get(m['created_at']) as String
    ..updatedAtText = _updatedAtTextCast.get(m['updated_at']) as String;
  @override
  Map<String, dynamic> columnsToMap() {
    GroupMonthlyBudget instance = this as GroupMonthlyBudget;
    Map<String, dynamic> map = <String, dynamic>{
      'id': instance.id,
      'group_id': instance.groupId,
      'month_key': instance.monthKey,
      'budget_cents': instance.budgetCents,
      'created_at': _createdAtTextCast.set(instance.createdAtText),
      'updated_at': _updatedAtTextCast.set(instance.updatedAtText),
    };

    return map;
  }

  @override
  dynamic $columnValue(String column) {
    GroupMonthlyBudget instance = this as GroupMonthlyBudget;
    switch (column) {
      case 'id':
        return instance.id;
      case 'group_id':
        return instance.groupId;
      case 'month_key':
        return instance.monthKey;
      case 'budget_cents':
        return instance.budgetCents;
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return super.$columnValue(column);
  }

  @override
  Map<String, dynamic> convertToMap(dynamic i) {
    GroupMonthlyBudget instance = i as GroupMonthlyBudget;
    Map<String, dynamic> map = instance.columnsToMap();

    return map;
  }

  @override
  Map<String, Type> get $decimalColumns => const <String, Type>{
    'month_key': String,
  };

  @override
  bool setColumnValue(String column, dynamic value) {
    GroupMonthlyBudget instance = this as GroupMonthlyBudget;
    switch (column) {
      case 'id':
        if (value is! int?) return false;
        instance.id = value;
        return true;
      case 'group_id':
        if (value is! int) return false;
        instance.groupId = value;
        return true;
      case 'month_key':
        if (value is num) value = '$value';
        if (value is! String) return false;
        instance.monthKey = value;
        return true;
      case 'budget_cents':
        if (value is! int) return false;
        instance.budgetCents = value;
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
  bool $copyColumnsFrom(Model<GroupMonthlyBudget> other) {
    GroupMonthlyBudget o = other as GroupMonthlyBudget;
    (this as GroupMonthlyBudget)
      ..id = o.id
      ..groupId = o.groupId
      ..monthKey = o.monthKey
      ..budgetCents = o.budgetCents
      ..createdAtText = o.createdAtText
      ..updatedAtText = o.updatedAtText;
    return true;
  }

  @override
  void writeJson(JsonWriter w) {
    List<String>? hide = $jsonHidden;
    // a class that extends the model can have its own toJson()
    if (hide == null || runtimeType != GroupMonthlyBudget) {
      w.value(toJson());
      return;
    }
    bool all = hide.isEmpty;
    GroupMonthlyBudget instance = this as GroupMonthlyBudget;
    w.startObject();
    if (all || !hide.contains('id')) {
      w.key('id');
      w.integer(instance.id);
    }
    if (all || !hide.contains('group_id')) {
      w.key('group_id');
      w.integer(instance.groupId);
    }
    if (all || !hide.contains('month_key')) {
      w.key('month_key');
      w.string(instance.monthKey);
    }
    if (all || !hide.contains('budget_cents')) {
      w.key('budget_cents');
      w.integer(instance.budgetCents);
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
    if (hide == null ||
        runtimeType != GroupMonthlyBudget ||
        hide.contains(key)) {
      return missing;
    }
    GroupMonthlyBudget instance = this as GroupMonthlyBudget;
    switch (key) {
      case 'id':
        return instance.id;
      case 'group_id':
        return instance.groupId;
      case 'month_key':
        return instance.monthKey;
      case 'budget_cents':
        return instance.budgetCents;
      case 'created_at':
        return _createdAtTextCast.set(instance.createdAtText);
      case 'updated_at':
        return _updatedAtTextCast.set(instance.updatedAtText);
    }
    return missing;
  }
}
