// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category.serializer.dart';

// **************************************************************************
// DoxSerializeGenerator
// **************************************************************************

// ignore_for_file: type=lint, unnecessary_null_comparison

/// The JSON writer of [CategorySerializer]. Dox gets it from
/// `lib/generated/container.g.dart`.
const SerializeWriter $CategorySerializerWriter = _$CategorySerializerWriter();

class _$CategorySerializerWriter implements SerializeWriter {
  const _$CategorySerializerWriter();

  static final JsonRun _idKey = JsonRun('{"id":');
  static final JsonRun _groupIdKey = JsonRun(',"groupId":');
  static final JsonRun _nameKey = JsonRun(',"name":');
  static final JsonRun _slugKey = JsonRun(',"slug":');
  static final JsonRun _iconKeyKey = JsonRun(',"iconKey":');
  static final JsonRun _colorKey = JsonRun(',"color":');
  static final JsonRun _budgetCentsKey = JsonRun(',"budgetCents":');
  static final JsonRun _createdAtKey = JsonRun(',"createdAt":');
  static final JsonRun _end = JsonRun('}');
  static final JsonRun _listStart = JsonRun('[');
  static final JsonRun _listEnd = JsonRun(']');

  @override
  Type get type => CategorySerializer;

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeCategorySerializer(object as CategorySerializer, writer);

  @override
  Object? toJsonValue(Object object) => (object as CategorySerializer).toJson();
}

/// Writes the JSON of [CategorySerializer], as `toJson()` gives it.
void $writeCategorySerializer(
  CategorySerializer serializer,
  JsonWriter writer,
) {
  List<Category>? items = Serializer.listOf(serializer);
  if (items == null) {
    if (Serializer.hasItem(serializer)) {
      $writeCategorySerializer$item(Serializer.itemOf(serializer), writer);
    } else {
      writer.value(null);
    }
    return;
  }
  writer.run(_$CategorySerializerWriter._listStart);
  for (int i = 0; i < items.length; i++) {
    if (i > 0) writer.run(JsonRun.comma);
    $writeCategorySerializer$item(items[i], writer);
  }
  writer.run(_$CategorySerializerWriter._listEnd);
}

/// Writes the map of `convert()` of [CategorySerializer].
void $writeCategorySerializer$item(Category m, JsonWriter writer) {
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
    writer.word(at, 0x3a22656d616e222c);
    writer.word(at + 8, 0x22);
    at += 9;
    at = writer.putText(at, m.name);
    writer.word(at, 0x2267756c73222c22);
    writer.word(at + 8, 0x223a);
    at += 10;
    at = writer.putText(at, m.slug);
    writer.word(at, 0x4b6e6f6369222c22);
    writer.word(at + 8, 0x223a227965);
    at += 13;
    at = writer.putText(at, m.iconKey);
    writer.word(at, 0x726f6c6f63222c22);
    writer.word(at + 8, 0x223a22);
    at += 11;
    at = writer.putText(at, m.color);
    writer.word(at, 0x6567647562222c22);
    writer.word(at + 8, 0x3a2273746e654374);
    at += 16;
    writer.end(at);
    writer.integer(m.budgetCents);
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
  writer.run(_$CategorySerializerWriter._idKey);
  writer.value(m.id);
  writer.run(_$CategorySerializerWriter._groupIdKey);
  writer.integer(m.groupId);
  writer.run(_$CategorySerializerWriter._nameKey);
  writer.string(m.name);
  writer.run(_$CategorySerializerWriter._slugKey);
  writer.string(m.slug);
  writer.run(_$CategorySerializerWriter._iconKeyKey);
  writer.string(m.iconKey);
  writer.run(_$CategorySerializerWriter._colorKey);
  writer.string(m.color);
  writer.run(_$CategorySerializerWriter._budgetCentsKey);
  writer.integer(m.budgetCents);
  writer.run(_$CategorySerializerWriter._createdAtKey);
  writer.string(DateUtil.toIso(m.createdAtText));
  writer.run(_$CategorySerializerWriter._end);
}
