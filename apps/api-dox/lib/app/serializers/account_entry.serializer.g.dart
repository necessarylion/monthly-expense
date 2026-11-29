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
