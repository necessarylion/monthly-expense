// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_member.serializer.dart';

// **************************************************************************
// DoxSerializeGenerator
// **************************************************************************

// ignore_for_file: type=lint, unnecessary_null_comparison

/// The JSON writer of [GroupMemberSerializer]. Dox gets it from
/// `lib/generated/container.g.dart`.
const SerializeWriter $GroupMemberSerializerWriter =
    _$GroupMemberSerializerWriter();

class _$GroupMemberSerializerWriter implements SerializeWriter {
  const _$GroupMemberSerializerWriter();

  static final JsonRun _idKey = JsonRun('{"id":');
  static final JsonRun _groupIdKey = JsonRun(',"groupId":');
  static final JsonRun _userIdKey = JsonRun(',"userId":');
  static final JsonRun _emailKey = JsonRun(',"email":');
  static final JsonRun _invitedByUserIdKey = JsonRun(',"invitedByUserId":');
  static final JsonRun _joinedAtKey = JsonRun(',"joinedAt":');
  static final JsonRun _pendingKey = JsonRun(',"pending":');
  static final JsonRun _end = JsonRun('}');
  static final JsonRun _listStart = JsonRun('[');
  static final JsonRun _listEnd = JsonRun(']');

  @override
  Type get type => GroupMemberSerializer;

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeGroupMemberSerializer(object as GroupMemberSerializer, writer);

  @override
  Object? toJsonValue(Object object) =>
      (object as GroupMemberSerializer).toJson();
}

/// Writes the JSON of [GroupMemberSerializer], as `toJson()` gives it.
void $writeGroupMemberSerializer(
  GroupMemberSerializer serializer,
  JsonWriter writer,
) {
  List<GroupMember>? items = Serializer.listOf(serializer);
  if (items == null) {
    if (Serializer.hasItem(serializer)) {
      $writeGroupMemberSerializer$item(Serializer.itemOf(serializer), writer);
    } else {
      writer.value(null);
    }
    return;
  }
  writer.run(_$GroupMemberSerializerWriter._listStart);
  for (int i = 0; i < items.length; i++) {
    if (i > 0) writer.run(JsonRun.comma);
    $writeGroupMemberSerializer$item(items[i], writer);
  }
  writer.run(_$GroupMemberSerializerWriter._listEnd);
}

/// Writes the map of `convert()` of [GroupMemberSerializer].
void $writeGroupMemberSerializer$item(GroupMember m, JsonWriter writer) {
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
    writer.word(at, 0x644972657375222c);
    writer.word(at + 8, 0x3a22);
    at += 10;
    writer.end(at);
    writer.integer(m.userId);
    at = writer.begin();
    writer.word(at, 0x226c69616d65222c);
    writer.word(at + 8, 0x223a);
    at += 10;
    at = writer.putText(at, m.email);
    writer.word(at, 0x7469766e69222c22);
    writer.word(at + 8, 0x7265735579426465);
    writer.word(at + 16, 0x3a226449);
    at += 20;
    writer.end(at);
    writer.integer(m.invitedByUserId);
    at = writer.begin();
    writer.word(at, 0x64656e696f6a222c);
    writer.word(at + 8, 0x3a227441);
    at += 12;
    writer.end(at);
    writer.string(DateUtil.toIso(m.joinedAt));
    at = writer.begin();
    writer.word(at, 0x6e69646e6570222c);
    writer.word(at + 8, 0x3a2267);
    at += 11;
    {
      bool $v = m.userId == null;
      writer.word(at, $v ? 0x65757274 : 0x65736c6166);
      at += $v ? 4 : 5;
    }
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$GroupMemberSerializerWriter._idKey);
  writer.value(m.id);
  writer.run(_$GroupMemberSerializerWriter._groupIdKey);
  writer.integer(m.groupId);
  writer.run(_$GroupMemberSerializerWriter._userIdKey);
  writer.integer(m.userId);
  writer.run(_$GroupMemberSerializerWriter._emailKey);
  writer.string(m.email);
  writer.run(_$GroupMemberSerializerWriter._invitedByUserIdKey);
  writer.integer(m.invitedByUserId);
  writer.run(_$GroupMemberSerializerWriter._joinedAtKey);
  writer.string(DateUtil.toIso(m.joinedAt));
  writer.run(_$GroupMemberSerializerWriter._pendingKey);
  writer.boolean(m.userId == null);
  writer.run(_$GroupMemberSerializerWriter._end);
}
