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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a226469227b);
    at += 6;
    writer.end(at);
    writer.value(expense.id);
    at = writer.begin();
    writer.word(at, 0x4970756f7267222c);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    at = writer.putInt(at, expense.groupId);
    writer.word(at, 0x657461657263222c);
    writer.word(at + 8, 0x4972657355794264);
    writer.word(at + 16, 0x3a2264);
    at += 19;
    writer.end(at);
    writer.integer(expense.createdByUserId);
    at = writer.begin();
    writer.word(at, 0x794264696170222c);
    writer.word(at + 8, 0x3a22644972657355);
    at += 16;
    writer.end(at);
    writer.integer(expense.payerId);
    at = writer.begin();
    writer.word(at, 0x6f6765746163222c);
    writer.word(at + 8, 0x3a2264497972);
    at += 14;
    writer.end(at);
    writer.integer(expense.categoryId);
    at = writer.begin();
    writer.word(at, 0x6e756f636361222c);
    writer.word(at + 8, 0x3a22644974);
    at += 13;
    writer.end(at);
    writer.integer(expense.walletAccountId);
    at = writer.begin();
    writer.word(at, 0x746e756f6d61222c);
    writer.word(at + 8, 0x3a2273746e6543);
    at += 15;
    at = writer.putInt(at, expense.amountCents);
    writer.word(at, 0x72727563636f222c);
    writer.word(at + 8, 0x223a226e4f6465);
    at += 15;
    at = writer.putText(at, expense.occurredOn);
    writer.word(at, 0x2265746f6e222c22);
    writer.word(at + 8, 0x3a);
    at += 9;
    writer.end(at);
    writer.string(expense.note);
    at = writer.begin();
    writer.word(at, 0x657461657263222c);
    writer.word(at + 8, 0x3a22744164);
    at += 13;
    writer.end(at);
    writer.string(DateUtil.toIso(expense.createdAtText));
    at = writer.begin();
    writer.word(at, 0x657461647075222c);
    writer.word(at + 8, 0x3a22744164);
    at += 13;
    writer.end(at);
    writer.string(DateUtil.toIso(expense.updatedAtText));
    at = writer.begin();
    writer.word(at, 0x6f6765746163222c);
    writer.word(at + 8, 0x3a227972);
    at += 12;
    writer.end(at);
    writer.value(CategorySerializer(m.category).toJson());
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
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
