// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user.serializer.dart';

// **************************************************************************
// DoxSerializeGenerator
// **************************************************************************

// ignore_for_file: type=lint, unnecessary_null_comparison

/// The JSON writer of [UserSerializer]. Dox gets it from
/// `lib/generated/container.g.dart`.
const SerializeWriter $UserSerializerWriter = _$UserSerializerWriter();

class _$UserSerializerWriter implements SerializeWriter {
  const _$UserSerializerWriter();

  static final JsonRun _idKey = JsonRun('{"id":');
  static final JsonRun _firebaseUidKey = JsonRun(',"firebaseUid":');
  static final JsonRun _emailKey = JsonRun(',"email":');
  static final JsonRun _displayNameKey = JsonRun(',"displayName":');
  static final JsonRun _photoUrlKey = JsonRun(',"photoUrl":');
  static final JsonRun _twoFactorEnabledKey = JsonRun(',"twoFactorEnabled":');
  static final JsonRun _end = JsonRun('}');
  static final JsonRun _listStart = JsonRun('[');
  static final JsonRun _listEnd = JsonRun(']');

  @override
  Type get type => UserSerializer;

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeUserSerializer(object as UserSerializer, writer);

  @override
  Object? toJsonValue(Object object) => (object as UserSerializer).toJson();
}

/// Writes the JSON of [UserSerializer], as `toJson()` gives it.
void $writeUserSerializer(UserSerializer serializer, JsonWriter writer) {
  List<User>? items = Serializer.listOf(serializer);
  if (items == null) {
    if (Serializer.hasItem(serializer)) {
      $writeUserSerializer$item(Serializer.itemOf(serializer), writer);
    } else {
      writer.value(null);
    }
    return;
  }
  writer.run(_$UserSerializerWriter._listStart);
  for (int i = 0; i < items.length; i++) {
    if (i > 0) writer.run(JsonRun.comma);
    $writeUserSerializer$item(items[i], writer);
  }
  writer.run(_$UserSerializerWriter._listEnd);
}

/// Writes the map of `convert()` of [UserSerializer].
void $writeUserSerializer$item(User m, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a226469227b);
    at += 6;
    writer.end(at);
    writer.value(m.id);
    at = writer.begin();
    writer.word(at, 0x616265726966222c);
    writer.word(at + 8, 0x223a226469556573);
    at += 16;
    at = writer.putText(at, m.firebaseUid);
    writer.word(at, 0x6c69616d65222c22);
    writer.word(at + 8, 0x223a22);
    at += 11;
    at = writer.putText(at, m.email);
    writer.word(at, 0x6c70736964222c22);
    writer.word(at + 8, 0x3a22656d614e7961);
    at += 16;
    writer.end(at);
    writer.string(m.displayName);
    at = writer.begin();
    writer.word(at, 0x556f746f6870222c);
    writer.word(at + 8, 0x3a226c72);
    at += 12;
    writer.end(at);
    writer.string(m.photoUrl);
    at = writer.begin();
    writer.word(at, 0x6361466f7774222c);
    writer.word(at + 8, 0x6c62616e45726f74);
    writer.word(at + 16, 0x3a226465);
    at += 20;
    {
      bool $v = m.totpEnabled == true;
      writer.word(at, $v ? 0x65757274 : 0x65736c6166);
      at += $v ? 4 : 5;
    }
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$UserSerializerWriter._idKey);
  writer.value(m.id);
  writer.run(_$UserSerializerWriter._firebaseUidKey);
  writer.string(m.firebaseUid);
  writer.run(_$UserSerializerWriter._emailKey);
  writer.string(m.email);
  writer.run(_$UserSerializerWriter._displayNameKey);
  writer.string(m.displayName);
  writer.run(_$UserSerializerWriter._photoUrlKey);
  writer.string(m.photoUrl);
  writer.run(_$UserSerializerWriter._twoFactorEnabledKey);
  writer.boolean(m.totpEnabled == true);
  writer.run(_$UserSerializerWriter._end);
}
