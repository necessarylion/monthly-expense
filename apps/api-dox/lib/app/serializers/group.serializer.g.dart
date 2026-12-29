// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group.serializer.dart';

// **************************************************************************
// DoxSerializeGenerator
// **************************************************************************

// ignore_for_file: type=lint, unnecessary_null_comparison

/// The JSON writer of [GroupSerializer]. Dox gets it from
/// `lib/generated/container.g.dart`.
const SerializeWriter $GroupSerializerWriter = _$GroupSerializerWriter();

class _$GroupSerializerWriter implements SerializeWriter {
  const _$GroupSerializerWriter();

  static final JsonRun _idKey = JsonRun('{"id":');
  static final JsonRun _nameKey = JsonRun(',"name":');
  static final JsonRun _currencyKey = JsonRun(',"currency":');
  static final JsonRun _createdByUserIdKey = JsonRun(',"createdByUserId":');
  static final JsonRun _splitEnabledKey = JsonRun(',"splitEnabled":');
  static final JsonRun _kindKey = JsonRun(',"kind":');
  static final JsonRun _tripStartKey = JsonRun(',"tripStart":');
  static final JsonRun _tripDaysKey = JsonRun(',"tripDays":');
  static final JsonRun _end = JsonRun('}');
  static final JsonRun _listStart = JsonRun('[');
  static final JsonRun _listEnd = JsonRun(']');

  @override
  Type get type => GroupSerializer;

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeGroupSerializer(object as GroupSerializer, writer);

  @override
  Object? toJsonValue(Object object) => (object as GroupSerializer).toJson();
}

/// Writes the JSON of [GroupSerializer], as `toJson()` gives it.
void $writeGroupSerializer(GroupSerializer serializer, JsonWriter writer) {
  List<Group>? items = Serializer.listOf(serializer);
  if (items == null) {
    if (Serializer.hasItem(serializer)) {
      $writeGroupSerializer$item(Serializer.itemOf(serializer), writer);
    } else {
      writer.value(null);
    }
    return;
  }
  writer.run(_$GroupSerializerWriter._listStart);
  for (int i = 0; i < items.length; i++) {
    if (i > 0) writer.run(JsonRun.comma);
    $writeGroupSerializer$item(items[i], writer);
  }
  writer.run(_$GroupSerializerWriter._listEnd);
}

/// Writes the map of `convert()` of [GroupSerializer].
void $writeGroupSerializer$item(Group m, JsonWriter writer) {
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
    writer.word(at, 0x6572727563222c22);
    writer.word(at + 8, 0x223a2279636e);
    at += 14;
    at = writer.putText(at, m.currency);
    writer.word(at, 0x7461657263222c22);
    writer.word(at + 8, 0x7265735579426465);
    writer.word(at + 16, 0x3a226449);
    at += 20;
    writer.end(at);
    writer.integer(m.createdByUserId);
    at = writer.begin();
    writer.word(at, 0x4574696c7073222c);
    writer.word(at + 8, 0x3a2264656c62616e);
    at += 16;
    {
      bool $v = m.splitEnabled ?? false;
      writer.word(at, $v ? 0x65757274 : 0x65736c6166);
      at += $v ? 4 : 5;
    }
    writer.word(at, 0x3a22646e696b222c);
    writer.word(at + 8, 0x22);
    at += 9;
    at = writer.putText(at, m.isTrip ? 'trip' : 'monthly');
    writer.word(at, 0x5370697274222c22);
    writer.word(at + 8, 0x3a2274726174);
    at += 14;
    writer.end(at);
    writer.string(m.tripStart);
    at = writer.begin();
    writer.word(at, 0x614470697274222c);
    writer.word(at + 8, 0x3a227379);
    at += 12;
    writer.end(at);
    writer.integer(m.tripDays);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$GroupSerializerWriter._idKey);
  writer.value(m.id);
  writer.run(_$GroupSerializerWriter._nameKey);
  writer.string(m.name);
  writer.run(_$GroupSerializerWriter._currencyKey);
  writer.string(m.currency);
  writer.run(_$GroupSerializerWriter._createdByUserIdKey);
  writer.integer(m.createdByUserId);
  writer.run(_$GroupSerializerWriter._splitEnabledKey);
  writer.boolean(m.splitEnabled ?? false);
  writer.run(_$GroupSerializerWriter._kindKey);
  writer.string(m.isTrip ? 'trip' : 'monthly');
  writer.run(_$GroupSerializerWriter._tripStartKey);
  writer.string(m.tripStart);
  writer.run(_$GroupSerializerWriter._tripDaysKey);
  writer.integer(m.tripDays);
  writer.run(_$GroupSerializerWriter._end);
}
