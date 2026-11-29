// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'category_pick.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CategoryPick].
const DtoSchema<CategoryPick> $CategoryPickDto = _$CategoryPickDto();

class _$CategoryPickDto extends DtoSchema<CategoryPick>
    implements JsonObjectWriter {
  const _$CategoryPickDto();

  static const Map<String, String> _messages = <String, String>{};

  static const Set<String> _keys = <String>{'categoryId'};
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
  writer.run(_$CategoryPickDto._categoryIdKey);
  writer.integer(dto.categoryId);
  writer.run(_$CategoryPickDto._end);
}
