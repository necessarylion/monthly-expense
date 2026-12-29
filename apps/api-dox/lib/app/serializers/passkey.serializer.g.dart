// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'passkey.serializer.dart';

// **************************************************************************
// DoxSerializeGenerator
// **************************************************************************

// ignore_for_file: type=lint, unnecessary_null_comparison

/// The JSON writer of [PasskeySerializer]. Dox gets it from
/// `lib/generated/container.g.dart`.
const SerializeWriter $PasskeySerializerWriter = _$PasskeySerializerWriter();

class _$PasskeySerializerWriter implements SerializeWriter {
  const _$PasskeySerializerWriter();

  static final JsonRun _idKey = JsonRun('{"id":');
  static final JsonRun _nameKey = JsonRun(',"name":');
  static final JsonRun _lastUsedAtKey = JsonRun(',"lastUsedAt":');
  static final JsonRun _createdAtKey = JsonRun(',"createdAt":');
  static final JsonRun _end = JsonRun('}');
  static final JsonRun _listStart = JsonRun('[');
  static final JsonRun _listEnd = JsonRun(']');

  @override
  Type get type => PasskeySerializer;

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writePasskeySerializer(object as PasskeySerializer, writer);

  @override
  Object? toJsonValue(Object object) => (object as PasskeySerializer).toJson();
}

/// Writes the JSON of [PasskeySerializer], as `toJson()` gives it.
void $writePasskeySerializer(PasskeySerializer serializer, JsonWriter writer) {
  List<Passkey>? items = Serializer.listOf(serializer);
  if (items == null) {
    if (Serializer.hasItem(serializer)) {
      $writePasskeySerializer$item(Serializer.itemOf(serializer), writer);
    } else {
      writer.value(null);
    }
    return;
  }
  writer.run(_$PasskeySerializerWriter._listStart);
  for (int i = 0; i < items.length; i++) {
    if (i > 0) writer.run(JsonRun.comma);
    $writePasskeySerializer$item(items[i], writer);
  }
  writer.run(_$PasskeySerializerWriter._listEnd);
}

/// Writes the map of `convert()` of [PasskeySerializer].
void $writePasskeySerializer$item(Passkey m, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a226469227b);
    at += 6;
    writer.end(at);
    writer.value(m.id);
    at = writer.begin();
    writer.word(at, 0x3a22656d616e222c);
    writer.word(at + 8, 0x22);
    at += 9;
    at = writer.putText(at, m.name);
    writer.word(at, 0x557473616c222c22);
    writer.word(at + 8, 0x3a227441646573);
    at += 15;
    writer.end(at);
    writer.string(DateUtil.toIso(m.lastUsedAt));
    at = writer.begin();
    writer.word(at, 0x657461657263222c);
    writer.word(at + 8, 0x3a22744164);
    at += 13;
    writer.end(at);
    writer.string(DateUtil.toIso(m.createdAtText));
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$PasskeySerializerWriter._idKey);
  writer.value(m.id);
  writer.run(_$PasskeySerializerWriter._nameKey);
  writer.string(m.name);
  writer.run(_$PasskeySerializerWriter._lastUsedAtKey);
  writer.string(DateUtil.toIso(m.lastUsedAt));
  writer.run(_$PasskeySerializerWriter._createdAtKey);
  writer.string(DateUtil.toIso(m.createdAtText));
  writer.run(_$PasskeySerializerWriter._end);
}
