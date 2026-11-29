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
