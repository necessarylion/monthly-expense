// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CreateExpense].
const DtoSchema<CreateExpense> $CreateExpenseDto = _$CreateExpenseDto();

class _$CreateExpenseDto extends DtoSchema<CreateExpense>
    implements JsonObjectWriter {
  const _$CreateExpenseDto();

  static const Map<String, String> _messages = <String, String>{};

  @override
  Type get type => CreateExpense;

  @override
  String get name => 'CreateExpense';

  @override
  bool get usesRequiredWhen => false;

  @override
  CreateExpense? convert(Object? input, DtoState state, List<Object> path) {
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
    // categoryId: int?
    Object? categoryId = state.integer(
      state.read(input, 'categoryId', emptyToNull: true),
      path,
      'categoryId',
      _messages,
    );
    // amount: num
    Object? amount = state.number(
      state.read(input, 'amount', emptyToNull: true),
      path,
      'amount',
      _messages,
    );
    if (amount == null || amount is Undefined)
      state.required(path, 'amount', _messages);
    // occurredOn: String
    Object? occurredOn = state.string(
      state.read(input, 'occurredOn', emptyToNull: true),
      path,
      'occurredOn',
      _messages,
    );
    if (occurredOn == null || occurredOn is Undefined)
      state.required(path, 'occurredOn', _messages);
    // note: String?
    Object? note = state.string(
      state.read(input, 'note', emptyToNull: true),
      path,
      'note',
      _messages,
      trim: true,
    );
    // accountId: Maybe<int?>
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
    if (occurredOn is String) {
      if (!(const DateFormatted('Y-m-d')
          .check(occurredOn, state.context(path, 'occurredOn', occurredOn)))) {
        state.failRule(
          const DateFormatted('Y-m-d'),
          path,
          'occurredOn',
          occurredOn,
          _messages,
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
    return CreateExpense(
      groupId: groupId is Undefined ? null : groupId as int?,
      categoryId: categoryId is Undefined ? null : categoryId as int?,
      amount: amount as num,
      occurredOn: occurredOn as String,
      note: note is Undefined ? null : note as String?,
      accountId: accountId is Undefined
          ? const Maybe<int?>.missing()
          : Maybe<int?>(accountId as int?),
    );
  }

  @override
  CreateExpense fromMap(Map<String, dynamic> map) {
    return CreateExpense(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      categoryId: map['categoryId'] == null
          ? null
          : ((map['categoryId'] as num).toInt()),
      amount: map['amount'] as num,
      occurredOn: map['occurredOn'] as String,
      note: map['note'] == null ? null : (map['note'] as String),
      accountId: map.containsKey('accountId')
          ? Maybe<int?>(
              map['accountId'] == null
                  ? null
                  : ((map['accountId'] as num).toInt()),
            )
          : const Maybe<int?>.missing(),
    );
  }

  @override
  Map<String, dynamic> toMap(CreateExpense dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      'categoryId': dto.categoryId,
      'amount': dto.amount,
      'occurredOn': dto.occurredOn,
      'note': dto.note,
      if (dto.accountId case Maybe<int?>(
        isPresent: true,
        value: int? accountId,
      ))
        'accountId': accountId,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeCreateExpense(object as CreateExpense, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'CreateExpense',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'categoryId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Category ID (see list_categories). Leave it out to have it picked from the note; the note is then required.',
        },
        'amount': <String, dynamic>{
          'type': 'number',
          'minimum': 0.01,
          'maximum': 10000000,
          'description': 'Amount in dollars (use a decimal, e.g. 12.50).',
        },
        'occurredOn': <String, dynamic>{
          'type': 'string',
          'description': 'Date the expense occurred, in YYYY-MM-DD.',
        },
        'note': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'maxLength': 500,
          'description':
              'What the money was for. Required when categoryId is left out.',
        },
        'accountId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Wallet to pay from (see list_wallets). Leave it out to use your default wallet of the group. Pass null to record no wallet entry.',
        },
      },
      'required': <dynamic>['amount', 'occurredOn'],
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'occurredOn',
    ], const DateFormatted('Y-m-d').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [CreateExpense], as `toMap()` gives it.
void $writeCreateExpense(CreateExpense dto, JsonWriter writer) {
  writer.startObject();
  writer.key('groupId');
  writer.integer(dto.groupId);
  writer.key('categoryId');
  writer.integer(dto.categoryId);
  writer.key('amount');
  writer.value(dto.amount);
  writer.key('occurredOn');
  writer.string(dto.occurredOn);
  writer.key('note');
  writer.string(dto.note);
  if (dto.accountId case Maybe<int?>(isPresent: true, value: int? accountId)) {
    writer.key('accountId');
    writer.integer(accountId);
  }
  writer.endObject();
}

/// The checks, the converter and the JSON Schema of [UpdateExpense].
const DtoSchema<UpdateExpense> $UpdateExpenseDto = _$UpdateExpenseDto();

class _$UpdateExpenseDto extends DtoSchema<UpdateExpense>
    implements JsonObjectWriter {
  const _$UpdateExpenseDto();

  static const Map<String, String> _messages = <String, String>{};

  @override
  Type get type => UpdateExpense;

  @override
  String get name => 'UpdateExpense';

  @override
  bool get usesRequiredWhen => false;

  @override
  UpdateExpense? convert(Object? input, DtoState state, List<Object> path) {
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
    // id: int?
    Object? id = state.integer(
      state.read(input, 'id', emptyToNull: true),
      path,
      'id',
      _messages,
    );
    // categoryId: int?
    Object? categoryId = state.integer(
      state.read(input, 'categoryId', emptyToNull: true),
      path,
      'categoryId',
      _messages,
    );
    // amount: num?
    Object? amount = state.number(
      state.read(input, 'amount', emptyToNull: true),
      path,
      'amount',
      _messages,
    );
    // occurredOn: String?
    Object? occurredOn = state.string(
      state.read(input, 'occurredOn', emptyToNull: true),
      path,
      'occurredOn',
      _messages,
    );
    // note: Maybe<String?>
    Object? note = state.string(
      state.read(input, 'note', emptyToNull: true),
      path,
      'note',
      _messages,
      trim: true,
    );
    // accountId: Maybe<int?>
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
    if (id is int) {
      if (!(id > 0)) {
        state.fail(
          path,
          'id',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          id,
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
    if (occurredOn is String) {
      if (!(const DateFormatted('Y-m-d')
          .check(occurredOn, state.context(path, 'occurredOn', occurredOn)))) {
        state.failRule(
          const DateFormatted('Y-m-d'),
          path,
          'occurredOn',
          occurredOn,
          _messages,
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
    return UpdateExpense(
      groupId: groupId is Undefined ? null : groupId as int?,
      id: id is Undefined ? null : id as int?,
      categoryId: categoryId is Undefined ? null : categoryId as int?,
      amount: amount is Undefined ? null : amount as num?,
      occurredOn: occurredOn is Undefined ? null : occurredOn as String?,
      note: note is Undefined
          ? const Maybe<String?>.missing()
          : Maybe<String?>(note as String?),
      accountId: accountId is Undefined
          ? const Maybe<int?>.missing()
          : Maybe<int?>(accountId as int?),
    );
  }

  @override
  UpdateExpense fromMap(Map<String, dynamic> map) {
    return UpdateExpense(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      id: map['id'] == null ? null : ((map['id'] as num).toInt()),
      categoryId: map['categoryId'] == null
          ? null
          : ((map['categoryId'] as num).toInt()),
      amount: map['amount'] == null ? null : (map['amount'] as num),
      occurredOn: map['occurredOn'] == null
          ? null
          : (map['occurredOn'] as String),
      note: map.containsKey('note')
          ? Maybe<String?>(map['note'] == null ? null : (map['note'] as String))
          : const Maybe<String?>.missing(),
      accountId: map.containsKey('accountId')
          ? Maybe<int?>(
              map['accountId'] == null
                  ? null
                  : ((map['accountId'] as num).toInt()),
            )
          : const Maybe<int?>.missing(),
    );
  }

  @override
  Map<String, dynamic> toMap(UpdateExpense dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      'id': dto.id,
      'categoryId': dto.categoryId,
      'amount': dto.amount,
      'occurredOn': dto.occurredOn,
      if (dto.note case Maybe<String?>(isPresent: true, value: String? note))
        'note': note,
      if (dto.accountId case Maybe<int?>(
        isPresent: true,
        value: int? accountId,
      ))
        'accountId': accountId,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeUpdateExpense(object as UpdateExpense, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'UpdateExpense',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'id': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Expense ID (see list_expenses). ID of the item (see the matching list tool). Needed by the MCP tools; HTTP takes it from the URL.',
        },
        'categoryId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'New category ID (see list_categories).',
        },
        'amount': <String, dynamic>{
          'type': <dynamic>['number', 'null'],
          'minimum': 0.01,
          'maximum': 10000000,
          'description': 'New amount in dollars.',
        },
        'occurredOn': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'description': 'New date in YYYY-MM-DD.',
        },
        'note': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'maxLength': 500,
          'description': 'New note. Pass null to clear it.',
        },
        'accountId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Wallet to pay from (see list_wallets). Pass null to remove the wallet entry. Leave it out to keep the wallet.',
        },
      },
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'occurredOn',
    ], const DateFormatted('Y-m-d').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [UpdateExpense], as `toMap()` gives it.
void $writeUpdateExpense(UpdateExpense dto, JsonWriter writer) {
  writer.startObject();
  writer.key('groupId');
  writer.integer(dto.groupId);
  writer.key('id');
  writer.integer(dto.id);
  writer.key('categoryId');
  writer.integer(dto.categoryId);
  writer.key('amount');
  writer.value(dto.amount);
  writer.key('occurredOn');
  writer.string(dto.occurredOn);
  if (dto.note case Maybe<String?>(isPresent: true, value: String? note)) {
    writer.key('note');
    writer.string(note);
  }
  if (dto.accountId case Maybe<int?>(isPresent: true, value: int? accountId)) {
    writer.key('accountId');
    writer.integer(accountId);
  }
  writer.endObject();
}

/// The checks, the converter and the JSON Schema of [MonthQuery].
const DtoSchema<MonthQuery> $MonthQueryDto = _$MonthQueryDto();

class _$MonthQueryDto extends DtoSchema<MonthQuery>
    implements JsonObjectWriter {
  const _$MonthQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _monthKey = JsonRun(',"month":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => MonthQuery;

  @override
  String get name => 'MonthQuery';

  @override
  Source get source => Source.query;

  @override
  bool get usesRequiredWhen => false;

  @override
  MonthQuery? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // groupId: int?
    Object? groupId = state.integer(
      state.read(input, 'groupId'),
      path,
      'groupId',
      _messages,
    );
    // month: String?
    Object? month = state.string(
      state.read(input, 'month'),
      path,
      'month',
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
    if (month is String) {
      if (!(const DateFormatted('Y-m')
          .check(month, state.context(path, 'month', month)))) {
        state.failRule(
          const DateFormatted('Y-m'),
          path,
          'month',
          month,
          _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return MonthQuery(
      groupId: groupId is Undefined ? null : groupId as int?,
      month: month is Undefined ? null : month as String?,
    );
  }

  @override
  MonthQuery fromMap(Map<String, dynamic> map) {
    return MonthQuery(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      month: map['month'] == null ? null : (map['month'] as String),
    );
  }

  @override
  Map<String, dynamic> toMap(MonthQuery dto) {
    return <String, dynamic>{'groupId': dto.groupId, 'month': dto.month};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeMonthQuery(object as MonthQuery, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'MonthQuery',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'month': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'description':
              'Month in YYYY-MM format. Defaults to the current month.',
        },
      },
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'month',
    ], const DateFormatted('Y-m').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [MonthQuery], as `toMap()` gives it.
void $writeMonthQuery(MonthQuery dto, JsonWriter writer) {
  writer.run(_$MonthQueryDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$MonthQueryDto._monthKey);
  writer.string(dto.month);
  writer.run(_$MonthQueryDto._end);
}

/// The checks, the converter and the JSON Schema of [SearchQuery].
const DtoSchema<SearchQuery> $SearchQueryDto = _$SearchQueryDto();

class _$SearchQueryDto extends DtoSchema<SearchQuery>
    implements JsonObjectWriter {
  const _$SearchQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _qKey = JsonRun(',"q":');
  static final JsonRun _categoryIdKey = JsonRun(',"categoryId":');
  static final JsonRun _fromKey = JsonRun(',"from":');
  static final JsonRun _toKey = JsonRun(',"to":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => SearchQuery;

  @override
  String get name => 'SearchQuery';

  @override
  Source get source => Source.query;

  @override
  bool get usesRequiredWhen => false;

  @override
  SearchQuery? convert(Object? input, DtoState state, List<Object> path) {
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
    // q: String?
    Object? qValue = state.string(
      state.read(input, 'q', emptyToNull: true),
      path,
      'q',
      _messages,
      trim: true,
    );
    // categoryId: int?
    Object? categoryId = state.integer(
      state.read(input, 'categoryId', emptyToNull: true),
      path,
      'categoryId',
      _messages,
    );
    // from: String?
    Object? from = state.string(
      state.read(input, 'from', emptyToNull: true),
      path,
      'from',
      _messages,
    );
    // to: String?
    Object? to = state.string(
      state.read(input, 'to', emptyToNull: true),
      path,
      'to',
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
    if (qValue is String) {
      if (!(qValue.runes.length <= 100)) {
        state.fail(
          path,
          'q',
          IssueCodes.maxLength,
          DefaultMessages.maxLength,
          qValue,
          params: const <String, Object?>{'max': 100},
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
    if (from is String) {
      if (!(const DateFormatted('Y-m-d')
          .check(from, state.context(path, 'from', from)))) {
        state.failRule(
          const DateFormatted('Y-m-d'),
          path,
          'from',
          from,
          _messages,
        );
      }
    }
    if (to is String) {
      if (!(const DateFormatted('Y-m-d')
          .check(to, state.context(path, 'to', to)))) {
        state.failRule(const DateFormatted('Y-m-d'), path, 'to', to, _messages);
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return SearchQuery(
      groupId: groupId is Undefined ? null : groupId as int?,
      q: qValue is Undefined ? null : qValue as String?,
      categoryId: categoryId is Undefined ? null : categoryId as int?,
      from: from is Undefined ? null : from as String?,
      to: to is Undefined ? null : to as String?,
    );
  }

  @override
  SearchQuery fromMap(Map<String, dynamic> map) {
    return SearchQuery(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      q: map['q'] == null ? null : (map['q'] as String),
      categoryId: map['categoryId'] == null
          ? null
          : ((map['categoryId'] as num).toInt()),
      from: map['from'] == null ? null : (map['from'] as String),
      to: map['to'] == null ? null : (map['to'] as String),
    );
  }

  @override
  Map<String, dynamic> toMap(SearchQuery dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      'q': dto.q,
      'categoryId': dto.categoryId,
      'from': dto.from,
      'to': dto.to,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeSearchQuery(object as SearchQuery, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'SearchQuery',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'q': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'maxLength': 100,
          'description': 'Text to find in the note or the category name.',
        },
        'categoryId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Only this category ID (see list_categories).',
        },
        'from': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'description': 'First date, YYYY-MM-DD.',
        },
        'to': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'description': 'Last date, YYYY-MM-DD.',
        },
      },
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'from',
    ], const DateFormatted('Y-m-d').toJsonSchema());
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'to',
    ], const DateFormatted('Y-m-d').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [SearchQuery], as `toMap()` gives it.
void $writeSearchQuery(SearchQuery dto, JsonWriter writer) {
  writer.run(_$SearchQueryDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$SearchQueryDto._qKey);
  writer.string(dto.q);
  writer.run(_$SearchQueryDto._categoryIdKey);
  writer.integer(dto.categoryId);
  writer.run(_$SearchQueryDto._fromKey);
  writer.string(dto.from);
  writer.run(_$SearchQueryDto._toKey);
  writer.string(dto.to);
  writer.run(_$SearchQueryDto._end);
}

/// The checks, the converter and the JSON Schema of [YearQuery].
const DtoSchema<YearQuery> $YearQueryDto = _$YearQueryDto();

class _$YearQueryDto extends DtoSchema<YearQuery> implements JsonObjectWriter {
  const _$YearQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _yearKey = JsonRun(',"year":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => YearQuery;

  @override
  String get name => 'YearQuery';

  @override
  Source get source => Source.query;

  @override
  bool get usesRequiredWhen => false;

  @override
  YearQuery? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // groupId: int?
    Object? groupId = state.integer(
      state.read(input, 'groupId'),
      path,
      'groupId',
      _messages,
    );
    // year: int?
    Object? year = state.integer(
      state.read(input, 'year'),
      path,
      'year',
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
    if (year is int) {
      if (!(year >= 2000)) {
        state.fail(
          path,
          'year',
          IssueCodes.min,
          DefaultMessages.min,
          year,
          params: const <String, Object?>{'min': 2000},
          messages: _messages,
        );
      } else if (!(year <= 2100)) {
        state.fail(
          path,
          'year',
          IssueCodes.max,
          DefaultMessages.max,
          year,
          params: const <String, Object?>{'max': 2100},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return YearQuery(
      groupId: groupId is Undefined ? null : groupId as int?,
      year: year is Undefined ? null : year as int?,
    );
  }

  @override
  YearQuery fromMap(Map<String, dynamic> map) {
    return YearQuery(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      year: map['year'] == null ? null : ((map['year'] as num).toInt()),
    );
  }

  @override
  Map<String, dynamic> toMap(YearQuery dto) {
    return <String, dynamic>{'groupId': dto.groupId, 'year': dto.year};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeYearQuery(object as YearQuery, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'YearQuery',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'year': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'minimum': 2000,
          'maximum': 2100,
          'description': 'Year, like 2026. Defaults to this year.',
        },
      },
    };
  }
}

/// Writes the JSON of [YearQuery], as `toMap()` gives it.
void $writeYearQuery(YearQuery dto, JsonWriter writer) {
  writer.run(_$YearQueryDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$YearQueryDto._yearKey);
  writer.integer(dto.year);
  writer.run(_$YearQueryDto._end);
}
