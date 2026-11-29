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
