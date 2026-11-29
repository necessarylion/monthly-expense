// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CreateRecurring].
const DtoSchema<CreateRecurring> $CreateRecurringDto = _$CreateRecurringDto();

class _$CreateRecurringDto extends DtoSchema<CreateRecurring>
    implements JsonObjectWriter {
  const _$CreateRecurringDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _categoryIdKey = JsonRun(',"categoryId":');
  static final JsonRun _amountKey = JsonRun(',"amount":');
  static final JsonRun _dayOfMonthKey = JsonRun(',"dayOfMonth":');
  static final JsonRun _noteKey = JsonRun(',"note":');
  static final JsonRun _accountIdKey = JsonRun(',"accountId":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => CreateRecurring;

  @override
  String get name => 'CreateRecurring';

  @override
  bool get usesRequiredWhen => false;

  @override
  CreateRecurring? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // groupId: int?
    Object? groupId = state.integer(
      state.read(input, 'groupId', emptyToNull: true),
      path,
      'groupId',
      _messages,
    );
    // categoryId: int
    Object? categoryId = state.integer(
      state.read(input, 'categoryId', emptyToNull: true),
      path,
      'categoryId',
      _messages,
    );
    if (categoryId == null || categoryId is Undefined)
      state.required(path, 'categoryId', _messages);
    // amount: num
    Object? amount = state.number(
      state.read(input, 'amount', emptyToNull: true),
      path,
      'amount',
      _messages,
    );
    if (amount == null || amount is Undefined)
      state.required(path, 'amount', _messages);
    // dayOfMonth: int
    Object? dayOfMonth = state.integer(
      state.read(input, 'dayOfMonth', emptyToNull: true),
      path,
      'dayOfMonth',
      _messages,
    );
    if (dayOfMonth == null || dayOfMonth is Undefined)
      state.required(path, 'dayOfMonth', _messages);
    // note: String?
    Object? note = state.string(
      state.read(input, 'note', emptyToNull: true),
      path,
      'note',
      _messages,
      trim: true,
    );
    // accountId: int?
    Object? accountId = state.integer(
      state.read(input, 'accountId', emptyToNull: true),
      path,
      'accountId',
      _messages,
    );
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (groupId is int) {
      if (!(groupId > 0)) {
        state.fail(
          path,
          'groupId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          groupId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (categoryId is int) {
      if (!(categoryId > 0)) {
        state.fail(
          path,
          'categoryId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          categoryId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (amount is num) {
      if (!(amount >= 0.01)) {
        state.fail(
          path,
          'amount',
          IssueCodes.min,
          DefaultMessages.min,
          amount,
          params: const <String, Object?>{'min': 0.01},
          messages: _messages,
        );
      } else if (!(amount <= 10000000)) {
        state.fail(
          path,
          'amount',
          IssueCodes.max,
          DefaultMessages.max,
          amount,
          params: const <String, Object?>{'max': 10000000},
          messages: _messages,
        );
      }
    }
    if (dayOfMonth is int) {
      if (!(dayOfMonth >= 1)) {
        state.fail(
          path,
          'dayOfMonth',
          IssueCodes.min,
          DefaultMessages.min,
          dayOfMonth,
          params: const <String, Object?>{'min': 1},
          messages: _messages,
        );
      } else if (!(dayOfMonth <= 31)) {
        state.fail(
          path,
          'dayOfMonth',
          IssueCodes.max,
          DefaultMessages.max,
          dayOfMonth,
          params: const <String, Object?>{'max': 31},
          messages: _messages,
        );
      }
    }
    if (note is String) {
      if (!(note.runes.length <= 500)) {
        state.fail(
          path,
          'note',
          IssueCodes.maxLength,
          DefaultMessages.maxLength,
          note,
          params: const <String, Object?>{'max': 500},
          messages: _messages,
        );
      }
    }
    if (accountId is int) {
      if (!(accountId > 0)) {
        state.fail(
          path,
          'accountId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          accountId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return CreateRecurring(
      groupId: groupId is Undefined ? null : groupId as int?,
      categoryId: categoryId as int,
      amount: amount as num,
      dayOfMonth: dayOfMonth as int,
      note: note is Undefined ? null : note as String?,
      accountId: accountId is Undefined ? null : accountId as int?,
    );
  }

  @override
  CreateRecurring fromMap(Map<String, dynamic> map) {
    return CreateRecurring(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      categoryId: (map['categoryId'] as num).toInt(),
      amount: map['amount'] as num,
      dayOfMonth: (map['dayOfMonth'] as num).toInt(),
      note: map['note'] == null ? null : (map['note'] as String),
      accountId: map['accountId'] == null
          ? null
          : ((map['accountId'] as num).toInt()),
    );
  }

  @override
  Map<String, dynamic> toMap(CreateRecurring dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      'categoryId': dto.categoryId,
      'amount': dto.amount,
      'dayOfMonth': dto.dayOfMonth,
      'note': dto.note,
      'accountId': dto.accountId,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeCreateRecurring(object as CreateRecurring, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'CreateRecurring',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'categoryId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Category ID (see list_categories).',
        },
        'amount': <String, dynamic>{
          'type': 'number',
          'minimum': 0.01,
          'maximum': 10000000,
          'description': 'Amount in dollars (use a decimal, e.g. 12.50).',
        },
        'dayOfMonth': <String, dynamic>{
          'type': 'integer',
          'minimum': 1,
          'maximum': 31,
          'description': 'Day of the month it is added, 1 to 31. A short month uses its last day.',
        },
        'note': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'maxLength': 500,
          'description': 'Optional note.',
        },
        'accountId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Wallet to pay from (see list_wallets). Leave it out to use your default wallet when it runs.',
        },
      },
      'required': <dynamic>['categoryId', 'amount', 'dayOfMonth'],
    };
  }
}

/// Writes the JSON of [CreateRecurring], as `toMap()` gives it.
void $writeCreateRecurring(CreateRecurring dto, JsonWriter writer) {
  writer.run(_$CreateRecurringDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$CreateRecurringDto._categoryIdKey);
  writer.integer(dto.categoryId);
  writer.run(_$CreateRecurringDto._amountKey);
  writer.value(dto.amount);
  writer.run(_$CreateRecurringDto._dayOfMonthKey);
  writer.integer(dto.dayOfMonth);
  writer.run(_$CreateRecurringDto._noteKey);
  writer.string(dto.note);
  writer.run(_$CreateRecurringDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$CreateRecurringDto._end);
}
