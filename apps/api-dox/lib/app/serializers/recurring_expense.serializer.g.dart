// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring_expense.serializer.dart';

// **************************************************************************
// DoxSerializeGenerator
// **************************************************************************

// ignore_for_file: type=lint, unnecessary_null_comparison

/// The JSON writer of [RecurringExpenseSerializer]. Dox gets it from
/// `lib/generated/container.g.dart`.
const SerializeWriter $RecurringExpenseSerializerWriter =
    _$RecurringExpenseSerializerWriter();

class _$RecurringExpenseSerializerWriter implements SerializeWriter {
  const _$RecurringExpenseSerializerWriter();

  static final JsonRun _idKey = JsonRun('{"id":');
  static final JsonRun _groupIdKey = JsonRun(',"groupId":');
  static final JsonRun _createdByUserIdKey = JsonRun(',"createdByUserId":');
  static final JsonRun _categoryIdKey = JsonRun(',"categoryId":');
  static final JsonRun _accountIdKey = JsonRun(',"accountId":');
  static final JsonRun _amountCentsKey = JsonRun(',"amountCents":');
  static final JsonRun _noteKey = JsonRun(',"note":');
  static final JsonRun _dayOfMonthKey = JsonRun(',"dayOfMonth":');
  static final JsonRun _nextOnKey = JsonRun(',"nextOn":');
  static final JsonRun _createdAtKey = JsonRun(',"createdAt":');
  static final JsonRun _end = JsonRun('}');
  static final JsonRun _listStart = JsonRun('[');
  static final JsonRun _listEnd = JsonRun(']');

  @override
  Type get type => RecurringExpenseSerializer;

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeRecurringExpenseSerializer(
        object as RecurringExpenseSerializer,
        writer,
      );

  @override
  Object? toJsonValue(Object object) =>
      (object as RecurringExpenseSerializer).toJson();
}

/// Writes the JSON of [RecurringExpenseSerializer], as `toJson()` gives it.
void $writeRecurringExpenseSerializer(
  RecurringExpenseSerializer serializer,
  JsonWriter writer,
) {
  List<RecurringExpense>? items = Serializer.listOf(serializer);
  if (items == null) {
    if (Serializer.hasItem(serializer)) {
      $writeRecurringExpenseSerializer$item(
        Serializer.itemOf(serializer),
        writer,
      );
    } else {
      writer.value(null);
    }
    return;
  }
  writer.run(_$RecurringExpenseSerializerWriter._listStart);
  for (int i = 0; i < items.length; i++) {
    if (i > 0) writer.run(JsonRun.comma);
    $writeRecurringExpenseSerializer$item(items[i], writer);
  }
  writer.run(_$RecurringExpenseSerializerWriter._listEnd);
}

/// Writes the map of `convert()` of [RecurringExpenseSerializer].
void $writeRecurringExpenseSerializer$item(
  RecurringExpense m,
  JsonWriter writer,
) {
  writer.run(_$RecurringExpenseSerializerWriter._idKey);
  writer.value(m.id);
  writer.run(_$RecurringExpenseSerializerWriter._groupIdKey);
  writer.integer(m.groupId);
  writer.run(_$RecurringExpenseSerializerWriter._createdByUserIdKey);
  writer.integer(m.createdByUserId);
  writer.run(_$RecurringExpenseSerializerWriter._categoryIdKey);
  writer.integer(m.categoryId);
  writer.run(_$RecurringExpenseSerializerWriter._accountIdKey);
  writer.integer(m.accountId);
  writer.run(_$RecurringExpenseSerializerWriter._amountCentsKey);
  writer.integer(m.amountCents);
  writer.run(_$RecurringExpenseSerializerWriter._noteKey);
  writer.string(m.note);
  writer.run(_$RecurringExpenseSerializerWriter._dayOfMonthKey);
  writer.integer(m.dayOfMonth);
  writer.run(_$RecurringExpenseSerializerWriter._nextOnKey);
  writer.string(m.nextOn);
  writer.run(_$RecurringExpenseSerializerWriter._createdAtKey);
  writer.string(DateUtil.toIso(m.createdAtText));
  writer.run(_$RecurringExpenseSerializerWriter._end);
}
