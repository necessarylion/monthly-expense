// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account_entry.serializer.dart';

// **************************************************************************
// DoxSerializeGenerator
// **************************************************************************

// ignore_for_file: type=lint, unnecessary_null_comparison

/// The JSON writer of [AccountEntrySerializer]. Dox gets it from
/// `lib/generated/container.g.dart`.
const SerializeWriter $AccountEntrySerializerWriter =
    _$AccountEntrySerializerWriter();

class _$AccountEntrySerializerWriter implements SerializeWriter {
  const _$AccountEntrySerializerWriter();

  static final JsonRun _idKey = JsonRun('{"id":');
  static final JsonRun _accountIdKey = JsonRun(',"accountId":');
  static final JsonRun _expenseIdKey = JsonRun(',"expenseId":');
  static final JsonRun _amountCentsKey = JsonRun(',"amountCents":');
  static final JsonRun _occurredOnKey = JsonRun(',"occurredOn":');
  static final JsonRun _noteKey = JsonRun(',"note":');
  static final JsonRun _createdAtKey = JsonRun(',"createdAt":');
  static final JsonRun _updatedAtKey = JsonRun(',"updatedAt":');
  static final JsonRun _end = JsonRun('}');
  static final JsonRun _listStart = JsonRun('[');
  static final JsonRun _listEnd = JsonRun(']');

  @override
  Type get type => AccountEntrySerializer;

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeAccountEntrySerializer(object as AccountEntrySerializer, writer);

  @override
  Object? toJsonValue(Object object) =>
      (object as AccountEntrySerializer).toJson();
}

/// Writes the JSON of [AccountEntrySerializer], as `toJson()` gives it.
void $writeAccountEntrySerializer(
  AccountEntrySerializer serializer,
  JsonWriter writer,
) {
  List<AccountEntry>? items = Serializer.listOf(serializer);
  if (items == null) {
    if (Serializer.hasItem(serializer)) {
      $writeAccountEntrySerializer$item(Serializer.itemOf(serializer), writer);
    } else {
      writer.value(null);
    }
    return;
  }
  writer.run(_$AccountEntrySerializerWriter._listStart);
  for (int i = 0; i < items.length; i++) {
    if (i > 0) writer.run(JsonRun.comma);
    $writeAccountEntrySerializer$item(items[i], writer);
  }
  writer.run(_$AccountEntrySerializerWriter._listEnd);
}

/// Writes the map of `convert()` of [AccountEntrySerializer].
void $writeAccountEntrySerializer$item(AccountEntry m, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a226469227b);
    at += 6;
    writer.end(at);
    writer.value(m.id);
    at = writer.begin();
    writer.word(at, 0x6e756f636361222c);
    writer.word(at + 8, 0x3a22644974);
    at += 13;
    at = writer.putInt(at, m.accountId);
    writer.word(at, 0x736e65707865222c);
    writer.word(at + 8, 0x3a22644965);
    at += 13;
    writer.end(at);
    writer.integer(m.expenseId);
    at = writer.begin();
    writer.word(at, 0x746e756f6d61222c);
    writer.word(at + 8, 0x3a2273746e6543);
    at += 15;
    at = writer.putInt(at, m.amountCents);
    writer.word(at, 0x72727563636f222c);
    writer.word(at + 8, 0x223a226e4f6465);
    at += 15;
    at = writer.putText(at, m.occurredOn);
    writer.word(at, 0x2265746f6e222c22);
    writer.word(at + 8, 0x3a);
    at += 9;
    writer.end(at);
    writer.string(m.note);
    at = writer.begin();
    writer.word(at, 0x657461657263222c);
    writer.word(at + 8, 0x3a22744164);
    at += 13;
    writer.end(at);
    writer.string(DateUtil.toIso(m.createdAtText));
    at = writer.begin();
    writer.word(at, 0x657461647075222c);
    writer.word(at + 8, 0x3a22744164);
    at += 13;
    writer.end(at);
    writer.string(DateUtil.toIso(m.updatedAtText));
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$AccountEntrySerializerWriter._idKey);
  writer.value(m.id);
  writer.run(_$AccountEntrySerializerWriter._accountIdKey);
  writer.integer(m.accountId);
  writer.run(_$AccountEntrySerializerWriter._expenseIdKey);
  writer.integer(m.expenseId);
  writer.run(_$AccountEntrySerializerWriter._amountCentsKey);
  writer.integer(m.amountCents);
  writer.run(_$AccountEntrySerializerWriter._occurredOnKey);
  writer.string(m.occurredOn);
  writer.run(_$AccountEntrySerializerWriter._noteKey);
  writer.string(m.note);
  writer.run(_$AccountEntrySerializerWriter._createdAtKey);
  writer.string(DateUtil.toIso(m.createdAtText));
  writer.run(_$AccountEntrySerializerWriter._updatedAtKey);
  writer.string(DateUtil.toIso(m.updatedAtText));
  writer.run(_$AccountEntrySerializerWriter._end);
}
