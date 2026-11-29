// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shopping_item.serializer.dart';

// **************************************************************************
// DoxSerializeGenerator
// **************************************************************************

// ignore_for_file: type=lint, unnecessary_null_comparison

/// The JSON writer of [ShoppingItemSerializer]. Dox gets it from
/// `lib/generated/container.g.dart`.
const SerializeWriter $ShoppingItemSerializerWriter =
    _$ShoppingItemSerializerWriter();

class _$ShoppingItemSerializerWriter implements SerializeWriter {
  const _$ShoppingItemSerializerWriter();

  static final JsonRun _idKey = JsonRun('{"id":');
  static final JsonRun _groupIdKey = JsonRun(',"groupId":');
  static final JsonRun _nameKey = JsonRun(',"name":');
  static final JsonRun _doneKey = JsonRun(',"done":');
  static final JsonRun _doneAtKey = JsonRun(',"doneAt":');
  static final JsonRun _createdByUserIdKey = JsonRun(',"createdByUserId":');
  static final JsonRun _createdAtKey = JsonRun(',"createdAt":');
  static final JsonRun _end = JsonRun('}');
  static final JsonRun _listStart = JsonRun('[');
  static final JsonRun _listEnd = JsonRun(']');

  @override
  Type get type => ShoppingItemSerializer;

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeShoppingItemSerializer(object as ShoppingItemSerializer, writer);

  @override
  Object? toJsonValue(Object object) =>
      (object as ShoppingItemSerializer).toJson();
}

/// Writes the JSON of [ShoppingItemSerializer], as `toJson()` gives it.
void $writeShoppingItemSerializer(
  ShoppingItemSerializer serializer,
  JsonWriter writer,
) {
  List<ShoppingItem>? items = Serializer.listOf(serializer);
  if (items == null) {
    if (Serializer.hasItem(serializer)) {
      $writeShoppingItemSerializer$item(Serializer.itemOf(serializer), writer);
    } else {
      writer.value(null);
    }
    return;
  }
  writer.run(_$ShoppingItemSerializerWriter._listStart);
  for (int i = 0; i < items.length; i++) {
    if (i > 0) writer.run(JsonRun.comma);
    $writeShoppingItemSerializer$item(items[i], writer);
  }
  writer.run(_$ShoppingItemSerializerWriter._listEnd);
}

/// Writes the map of `convert()` of [ShoppingItemSerializer].
void $writeShoppingItemSerializer$item(ShoppingItem m, JsonWriter writer) {
  writer.run(_$ShoppingItemSerializerWriter._idKey);
  writer.value(m.id);
  writer.run(_$ShoppingItemSerializerWriter._groupIdKey);
  writer.integer(m.groupId);
  writer.run(_$ShoppingItemSerializerWriter._nameKey);
  writer.string(m.name);
  writer.run(_$ShoppingItemSerializerWriter._doneKey);
  writer.boolean(m.doneAt != null);
  writer.run(_$ShoppingItemSerializerWriter._doneAtKey);
  writer.string(DateUtil.toIso(m.doneAt));
  writer.run(_$ShoppingItemSerializerWriter._createdByUserIdKey);
  writer.integer(m.createdByUserId);
  writer.run(_$ShoppingItemSerializerWriter._createdAtKey);
  writer.string(DateUtil.toIso(m.createdAtText));
  writer.run(_$ShoppingItemSerializerWriter._end);
}
