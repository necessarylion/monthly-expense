// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.serializer.dart';

// **************************************************************************
// DoxSerializeGenerator
// **************************************************************************

// ignore_for_file: type=lint, unnecessary_null_comparison

/// The JSON writer of [AccountSerializer]. Dox gets it from
/// `lib/generated/container.g.dart`.
const SerializeWriter $AccountSerializerWriter = _$AccountSerializerWriter();

class _$AccountSerializerWriter implements SerializeWriter {
  const _$AccountSerializerWriter();

  static final JsonRun _idKey = JsonRun('{"id":');
  static final JsonRun _userIdKey = JsonRun(',"userId":');
  static final JsonRun _nameKey = JsonRun(',"name":');
  static final JsonRun _currencyKey = JsonRun(',"currency":');
  static final JsonRun _colorKey = JsonRun(',"color":');
  static final JsonRun _includeInTotalKey = JsonRun(',"includeInTotal":');
  static final JsonRun _createdAtKey = JsonRun(',"createdAt":');
  static final JsonRun _updatedAtKey = JsonRun(',"updatedAt":');
  static final JsonRun _end = JsonRun('}');
  static final JsonRun _listStart = JsonRun('[');
  static final JsonRun _listEnd = JsonRun(']');

  @override
  Type get type => AccountSerializer;

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeAccountSerializer(object as AccountSerializer, writer);

  @override
  Object? toJsonValue(Object object) => (object as AccountSerializer).toJson();
}

/// Writes the JSON of [AccountSerializer], as `toJson()` gives it.
void $writeAccountSerializer(AccountSerializer serializer, JsonWriter writer) {
  List<Account>? items = Serializer.listOf(serializer);
  if (items == null) {
    if (Serializer.hasItem(serializer)) {
      $writeAccountSerializer$item(Serializer.itemOf(serializer), writer);
    } else {
      writer.value(null);
    }
    return;
  }
  writer.run(_$AccountSerializerWriter._listStart);
  for (int i = 0; i < items.length; i++) {
    if (i > 0) writer.run(JsonRun.comma);
    $writeAccountSerializer$item(items[i], writer);
  }
  writer.run(_$AccountSerializerWriter._listEnd);
}

/// Writes the map of `convert()` of [AccountSerializer].
void $writeAccountSerializer$item(Account m, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a226469227b);
    at += 6;
    writer.end(at);
    writer.value(m.id);
    at = writer.begin();
    writer.word(at, 0x644972657375222c);
    writer.word(at + 8, 0x3a22);
    at += 10;
    at = writer.putInt(at, m.userId);
    writer.word(at, 0x3a22656d616e222c);
    writer.word(at + 8, 0x22);
    at += 9;
    at = writer.putText(at, m.name);
    writer.word(at, 0x6572727563222c22);
    writer.word(at + 8, 0x223a2279636e);
    at += 14;
    at = writer.putText(at, m.currency);
    writer.word(at, 0x726f6c6f63222c22);
    writer.word(at + 8, 0x223a22);
    at += 11;
    at = writer.putText(at, m.color);
    writer.word(at, 0x756c636e69222c22);
    writer.word(at + 8, 0x61746f546e496564);
    writer.word(at + 16, 0x3a226c);
    at += 19;
    {
      bool $v = m.includeInTotal;
      writer.word(at, $v ? 0x65757274 : 0x65736c6166);
      at += $v ? 4 : 5;
    }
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
  writer.run(_$AccountSerializerWriter._idKey);
  writer.value(m.id);
  writer.run(_$AccountSerializerWriter._userIdKey);
  writer.integer(m.userId);
  writer.run(_$AccountSerializerWriter._nameKey);
  writer.string(m.name);
  writer.run(_$AccountSerializerWriter._currencyKey);
  writer.string(m.currency);
  writer.run(_$AccountSerializerWriter._colorKey);
  writer.string(m.color);
  writer.run(_$AccountSerializerWriter._includeInTotalKey);
  writer.boolean(m.includeInTotal);
  writer.run(_$AccountSerializerWriter._createdAtKey);
  writer.string(DateUtil.toIso(m.createdAtText));
  writer.run(_$AccountSerializerWriter._updatedAtKey);
  writer.string(DateUtil.toIso(m.updatedAtText));
  writer.run(_$AccountSerializerWriter._end);
}
