// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quick_add_pick.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [QuickAddPick].
const DtoSchema<QuickAddPick> $QuickAddPickDto = _$QuickAddPickDto();

class _$QuickAddPickDto extends DtoSchema<QuickAddPick>
    implements JsonObjectWriter {
  const _$QuickAddPickDto();

  static const Map<String, String> _messages = <String, String>{};

  static const Set<String> _keys = <String>{'ids'};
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
