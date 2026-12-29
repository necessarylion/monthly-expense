// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_pick.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CategoryPick].
const DtoSchema<CategoryPick> $CategoryPickDto = _$CategoryPickDto();

class _$CategoryPickDto extends DtoSchema<CategoryPick>
    implements JsonObjectWriter, JsonObjectReader {
  const _$CategoryPickDto();

  static const Map<String, String> _messages = <String, String>{};

  static const Set<String> _keys = <String>{'categoryId'};
  static final JsonKeys _jsonKeys = JsonKeys(const <String>['categoryId']);
  static final JsonRun _categoryIdKey = JsonRun('{"categoryId":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => CategoryPick;

  @override
  String get name => 'CategoryPick';

  @override
  bool get usesRequiredWhen => false;

  @override
  CategoryPick? convert(Object? input, DtoState state, List<Object> path) {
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
    // categoryId: int
    Object? categoryId = state.integer(
      state.read(input, 'categoryId'),
      path,
      'categoryId',
      _messages,
    );
    if (categoryId == null || categoryId is Undefined)
      state.required(path, 'categoryId', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (state.issues.length != issuesBefore) return null;
    return CategoryPick(categoryId: categoryId as int);
  }

  @override
  CategoryPick? readObject(JsonBodyReader $reader, DtoState state) {
    int? categoryId;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x726f676574616322 &&
          $reader.wordAt($p + 6) == 0x203a22644979726f) {
        $p += 14;
      } else if ($reader.wordAt($p) == 0x726f676574616322 &&
          $reader.wordAt($p + 5) == 0x3a22644979726f67) {
        $p += 13;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          categoryId = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          categoryId = _read0($reader, state);
          $p = $reader.here;
        }
      }
      $last = 1;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, categoryId);
    }
    return _readRest($reader, state, $last, $p, categoryId);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static CategoryPick? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    int? categoryId,
  ) {
    _$CategoryPickDraft $o = _$CategoryPickDraft()..categoryId = categoryId;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x726f676574616322 &&
              $reader.wordAt($p + 5) == 0x3a22644979726f67) {
            int $at = $reader.spaceAt($p + 13);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.categoryId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.categoryId = _read0($reader, state);
        default:
          $reader.giveUp();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.categoryId);
  }

  static int _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? categoryId;
    categoryId = state.integer(
      $reader.integer(),
      path,
      'categoryId',
      _messages,
    );
    if (categoryId == null || categoryId is Undefined) $reader.giveUp();

    return categoryId as int;
  }

  @pragma('vm:prefer-inline')
  static CategoryPick? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? categoryId,
  ) {
    if (categoryId == null) $reader.giveUp();
    $reader.end();
    return CategoryPick(categoryId: categoryId as int);
  }

  @override
  CategoryPick fromMap(Map<String, dynamic> map) {
    return CategoryPick(categoryId: (map['categoryId'] as num).toInt());
  }

  @override
  Map<String, dynamic> toMap(CategoryPick dto) {
    return <String, dynamic>{'categoryId': dto.categoryId};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeCategoryPick(object as CategoryPick, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'CategoryPick',
      'properties': <String, dynamic>{
        'categoryId': <String, dynamic>{
          'type': 'integer',
          'description': 'The id of the category the expense belongs to, from the list you got.',
        },
      },
      'required': <dynamic>['categoryId'],
      'additionalProperties': false,
    };
  }
}

/// Writes the JSON of [CategoryPick], as `toMap()` gives it.
void $writeCategoryPick(CategoryPick dto, JsonWriter writer) {
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x6f6765746163227b);
    writer.word(at + 8, 0x3a2264497972);
    at += 14;
    at = writer.putInt(at, dto.categoryId);
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$CategoryPickDto._categoryIdKey);
  writer.integer(dto.categoryId);
  writer.run(_$CategoryPickDto._end);
}

/// The values of a [CategoryPick] while its JSON is read.
final class _$CategoryPickDraft {
  int? categoryId;
}
