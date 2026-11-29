// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'mcp_token.serializer.dart';

// **************************************************************************
// DoxSerializeGenerator
// **************************************************************************

// ignore_for_file: type=lint, unnecessary_null_comparison

/// The JSON writer of [McpTokenSerializer]. Dox gets it from
/// `lib/generated/container.g.dart`.
const SerializeWriter $McpTokenSerializerWriter = _$McpTokenSerializerWriter();

class _$McpTokenSerializerWriter implements SerializeWriter {
  const _$McpTokenSerializerWriter();

  static final JsonRun _idKey = JsonRun('{"id":');
  static final JsonRun _nameKey = JsonRun(',"name":');
  static final JsonRun _lastUsedAtKey = JsonRun(',"lastUsedAt":');
  static final JsonRun _createdAtKey = JsonRun(',"createdAt":');
  static final JsonRun _end = JsonRun('}');
  static final JsonRun _listStart = JsonRun('[');
  static final JsonRun _listEnd = JsonRun(']');

  @override
  Type get type => McpTokenSerializer;

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeMcpTokenSerializer(object as McpTokenSerializer, writer);

  @override
  Object? toJsonValue(Object object) => (object as McpTokenSerializer).toJson();
}

/// Writes the JSON of [McpTokenSerializer], as `toJson()` gives it.
void $writeMcpTokenSerializer(
  McpTokenSerializer serializer,
  JsonWriter writer,
) {
  List<McpToken>? items = Serializer.listOf(serializer);
  if (items == null) {
    if (Serializer.hasItem(serializer)) {
      $writeMcpTokenSerializer$item(Serializer.itemOf(serializer), writer);
    } else {
      writer.value(null);
    }
    return;
  }
  writer.run(_$McpTokenSerializerWriter._listStart);
  for (int i = 0; i < items.length; i++) {
    if (i > 0) writer.run(JsonRun.comma);
    $writeMcpTokenSerializer$item(items[i], writer);
  }
  writer.run(_$McpTokenSerializerWriter._listEnd);
}

/// Writes the map of `convert()` of [McpTokenSerializer].
void $writeMcpTokenSerializer$item(McpToken m, JsonWriter writer) {
  writer.run(_$McpTokenSerializerWriter._idKey);
  writer.value(m.id);
  writer.run(_$McpTokenSerializerWriter._nameKey);
  writer.string(m.name);
  writer.run(_$McpTokenSerializerWriter._lastUsedAtKey);
  writer.string(DateUtil.toIso(m.lastUsedAt));
  writer.run(_$McpTokenSerializerWriter._createdAtKey);
  writer.string(DateUtil.toIso(m.createdAtText));
  writer.run(_$McpTokenSerializerWriter._end);
}
