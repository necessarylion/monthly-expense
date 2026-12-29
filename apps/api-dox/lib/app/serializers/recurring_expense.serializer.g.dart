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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a226469227b);
    at += 6;
    writer.end(at);
    writer.value(m.id);
    at = writer.begin();
    writer.word(at, 0x4970756f7267222c);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    at = writer.putInt(at, m.groupId);
    writer.word(at, 0x657461657263222c);
    writer.word(at + 8, 0x4972657355794264);
    writer.word(at + 16, 0x3a2264);
    at += 19;
    writer.end(at);
    writer.integer(m.createdByUserId);
    at = writer.begin();
    writer.word(at, 0x6f6765746163222c);
    writer.word(at + 8, 0x3a2264497972);
    at += 14;
    writer.end(at);
    writer.integer(m.categoryId);
    at = writer.begin();
    writer.word(at, 0x6e756f636361222c);
    writer.word(at + 8, 0x3a22644974);
    at += 13;
    writer.end(at);
    writer.integer(m.accountId);
    at = writer.begin();
    writer.word(at, 0x746e756f6d61222c);
    writer.word(at + 8, 0x3a2273746e6543);
    at += 15;
    at = writer.putInt(at, m.amountCents);
    writer.word(at, 0x3a2265746f6e222c);
    at += 8;
    writer.end(at);
    writer.string(m.note);
    at = writer.begin();
    writer.word(at, 0x4d664f796164222c);
    writer.word(at + 8, 0x3a2268746e6f);
    at += 14;
    at = writer.putInt(at, m.dayOfMonth);
    writer.word(at, 0x6e4f7478656e222c);
    writer.word(at + 8, 0x223a22);
    at += 11;
    at = writer.putText(at, m.nextOn);
    writer.word(at, 0x7461657263222c22);
    writer.word(at + 8, 0x3a2274416465);
    at += 14;
    writer.end(at);
    writer.string(DateUtil.toIso(m.createdAtText));
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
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
