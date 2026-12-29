// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_add_pick.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [QuickAddPick].
const DtoSchema<QuickAddPick> $QuickAddPickDto = _$QuickAddPickDto();

class _$QuickAddPickDto extends DtoSchema<QuickAddPick>
    implements JsonObjectWriter, JsonObjectReader {
  const _$QuickAddPickDto();

  static const Map<String, String> _messages = <String, String>{};

  static const Set<String> _keys = <String>{'ids'};
  static final JsonKeys _jsonKeys = JsonKeys(const <String>['ids']);
  static final JsonRun _idsKey = JsonRun('{"ids":[');
  static final JsonRun _end = JsonRun(']}');

  @override
  Type get type => QuickAddPick;

  @override
  String get name => 'QuickAddPick';

  @override
  bool get usesRequiredWhen => false;

  @override
  QuickAddPick? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    for (Object? k in input.keys) {
      if (!_keys.contains(k)) {
        state.fail(
          path,
          '$k',
          IssueCodes.unrecognizedKeys,
          DefaultMessages.notAllowed,
          input[k],
          messages: _messages,
        );
      }
    }
    // ids: List<int>
    Object? ids = state.list(state.read(input, 'ids'), path, 'ids', _messages);
    if (ids is List) {
      int b0 = state.issues.length;
      List<Object> q0 = <Object>[...path, 'ids'];
      List<int> o0 = <int>[];
      for (int i0 = 0; i0 < ids.length; i0++) {
        Object? x0 = state.integer(ids[i0], q0, i0, _messages);
        if (x0 == null || x0 is Undefined) {
          state.required(q0, i0, _messages);
        } else if (x0 is! Invalid) {
          o0.add(x0 as int);
        }
      }
      ids = state.issues.length != b0 ? invalid : o0;
    }
    if (ids == null || ids is Undefined || state.emptyList(ids)) {
      state.required(path, 'ids', _messages);
      ids = invalid;
    }
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (state.issues.length != issuesBefore) return null;
    return QuickAddPick(ids: ids as List<int>);
  }

  @override
  QuickAddPick? readObject(JsonBodyReader $reader, DtoState state) {
    List<int>? ids;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if (($reader.wordAt($p) & 0xffffffffffffff) == 0x203a2273646922) {
        $p += 7;
      } else if (($reader.wordAt($p) & 0xffffffffffff) == 0x3a2273646922) {
        $p += 6;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      ids = _read0($reader, state);
      $p = $reader.here;
      $last = 1;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, ids);
    }
    return _readRest($reader, state, $last, $p, ids);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static QuickAddPick? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    List<int>? ids,
  ) {
    _$QuickAddPickDraft $o = _$QuickAddPickDraft()..ids = ids;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if (($reader.wordAt($p) & 0xffffffffffff) == 0x3a2273646922) {
            int $at = $reader.spaceAt($p + 6);
            $reader.here = $at;
            $o.ids = _read0($reader, state);
            $p = $reader.here;
            $last = 1;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.ids = _read0($reader, state);
        default:
          $reader.giveUp();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.ids);
  }

  static List<int> _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? ids;
    if ($reader.startList()) {
      List<int> o0 = <int>[];
      for (bool k0 = $reader.firstItem(); k0; k0 = $reader.nextItem()) {
        Object? x0;
        x0 = state.integer($reader.integer(), path, 0, _messages);
        if (x0 == null || x0 is Undefined) $reader.giveUp();
        o0.add(x0 as int);
      }
      ids = o0;
    } else {
      ids = null;
    }
    if (ids == null || ids is Undefined) $reader.giveUp();

    return ids as List<int>;
  }

  @pragma('vm:prefer-inline')
  static QuickAddPick? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? ids,
  ) {
    if (ids == null || state.emptyList(ids)) $reader.giveUp();
    $reader.end();
    return QuickAddPick(ids: ids as List<int>);
  }

  @override
  QuickAddPick fromMap(Map<String, dynamic> map) {
    return QuickAddPick(
      ids: <int>[
        for (Object? x0 in map['ids'] as List<dynamic>) (x0 as num).toInt(),
      ],
    );
  }

  @override
  Map<String, dynamic> toMap(QuickAddPick dto) {
    return <String, dynamic>{'ids': dto.ids};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeQuickAddPick(object as QuickAddPick, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'QuickAddPick',
      'properties': <String, dynamic>{
        'ids': <String, dynamic>{
          'type': 'array',
          'items': <String, dynamic>{'type': 'integer'},
          'description':
              'The ids of the rows to show, taken from the list you got.',
        },
      },
      'required': <dynamic>['ids'],
      'additionalProperties': false,
    };
  }
}

/// Writes the JSON of [QuickAddPick], as `toMap()` gives it.
void $writeQuickAddPick(QuickAddPick dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x5b3a22736469227b);
    at += 8;
    {
      List<int> ids = dto.ids;
      for (int i = 0; i < ids.length; i++) {
        writer.room(at);
        if (i > 0) {
          writer.word(at, 0x2c);
          at += 1;
        }
        at = writer.putInt(at, ids[i]);
      }
    }
    writer.room(at);
    writer.word(at, 0x7d5d);
    at += 2;
    writer.end(at);
    return;
  }
  writer.run(_$QuickAddPickDto._idsKey);
  {
    List<int> ids = dto.ids;
    for (int i = 0; i < ids.length; i++) {
      if (i > 0) writer.run(JsonRun.comma);
      writer.integer(ids[i]);
    }
  }
  writer.run(_$QuickAddPickDto._end);
}

/// The values of a [QuickAddPick] while its JSON is read.
final class _$QuickAddPickDraft {
  List<int>? ids;
}
