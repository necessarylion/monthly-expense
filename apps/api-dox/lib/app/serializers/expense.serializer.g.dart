// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense.serializer.dart';

// **************************************************************************
// DoxSerializeGenerator
// **************************************************************************

// ignore_for_file: type=lint, unnecessary_null_comparison

/// The JSON writer of [ExpenseSerializer]. Dox gets it from
/// `lib/generated/container.g.dart`.
const SerializeWriter $ExpenseSerializerWriter = _$ExpenseSerializerWriter();

class _$ExpenseSerializerWriter implements SerializeWriter {
  const _$ExpenseSerializerWriter();

  static final JsonRun _idKey = JsonRun('{"id":');
  static final JsonRun _groupIdKey = JsonRun(',"groupId":');
  static final JsonRun _createdByUserIdKey = JsonRun(',"createdByUserId":');
  static final JsonRun _paidByUserIdKey = JsonRun(',"paidByUserId":');
  static final JsonRun _categoryIdKey = JsonRun(',"categoryId":');
  static final JsonRun _accountIdKey = JsonRun(',"accountId":');
  static final JsonRun _amountCentsKey = JsonRun(',"amountCents":');
  static final JsonRun _occurredOnKey = JsonRun(',"occurredOn":');
  static final JsonRun _noteKey = JsonRun(',"note":');
  static final JsonRun _createdAtKey = JsonRun(',"createdAt":');
  static final JsonRun _updatedAtKey = JsonRun(',"updatedAt":');
  static final JsonRun _categoryKey = JsonRun(',"category":');
  static final JsonRun _end = JsonRun('}');
  static final JsonRun _listStart = JsonRun('[');
  static final JsonRun _listEnd = JsonRun(']');

  @override
  Type get type => ExpenseSerializer;

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeExpenseSerializer(object as ExpenseSerializer, writer);

  @override
  Object? toJsonValue(Object object) => (object as ExpenseSerializer).toJson();
}

/// Writes the JSON of [ExpenseSerializer], as `toJson()` gives it.
void $writeExpenseSerializer(ExpenseSerializer serializer, JsonWriter writer) {
  List<ExpenseWithCategory>? items = Serializer.listOf(serializer);
  if (items == null) {
    if (Serializer.hasItem(serializer)) {
      $writeExpenseSerializer$item(Serializer.itemOf(serializer), writer);
    } else {
      writer.value(null);
    }
    return;
  }
  writer.run(_$ExpenseSerializerWriter._listStart);
  for (int i = 0; i < items.length; i++) {
    if (i > 0) writer.run(JsonRun.comma);
    $writeExpenseSerializer$item(items[i], writer);
  }
  writer.run(_$ExpenseSerializerWriter._listEnd);
}

/// Writes the map of `convert()` of [ExpenseSerializer].
void $writeExpenseSerializer$item(ExpenseWithCategory m, JsonWriter writer) {
  Expense expense = m.expense;
  writer.run(_$ExpenseSerializerWriter._idKey);
  writer.value(expense.id);
  writer.run(_$ExpenseSerializerWriter._groupIdKey);
  writer.integer(expense.groupId);
  writer.run(_$ExpenseSerializerWriter._createdByUserIdKey);
  writer.integer(expense.createdByUserId);
  writer.run(_$ExpenseSerializerWriter._paidByUserIdKey);
  writer.integer(expense.payerId);
  writer.run(_$ExpenseSerializerWriter._categoryIdKey);
  writer.integer(expense.categoryId);
  writer.run(_$ExpenseSerializerWriter._accountIdKey);
  writer.integer(expense.walletAccountId);
  writer.run(_$ExpenseSerializerWriter._amountCentsKey);
  writer.integer(expense.amountCents);
  writer.run(_$ExpenseSerializerWriter._occurredOnKey);
  writer.string(expense.occurredOn);
  writer.run(_$ExpenseSerializerWriter._noteKey);
  writer.string(expense.note);
  writer.run(_$ExpenseSerializerWriter._createdAtKey);
  writer.string(DateUtil.toIso(expense.createdAtText));
  writer.run(_$ExpenseSerializerWriter._updatedAtKey);
  writer.string(DateUtil.toIso(expense.updatedAtText));
  writer.run(_$ExpenseSerializerWriter._categoryKey);
  writer.value(CategorySerializer(m.category).toJson());
  writer.run(_$ExpenseSerializerWriter._end);
}
