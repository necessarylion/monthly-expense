// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CreateAccount].
const DtoSchema<CreateAccount> $CreateAccountDto = _$CreateAccountDto();

class _$CreateAccountDto extends DtoSchema<CreateAccount>
    implements JsonObjectWriter {
  const _$CreateAccountDto();

  static const Map<String, String> _messages = <String, String>{};

  static final RegExp _r0 = RegExp('^(?:[A-Z]{3})\$');
  static final JsonRun _nameKey = JsonRun('{"name":');
  static final JsonRun _currencyKey = JsonRun(',"currency":');
  static final JsonRun _colorKey = JsonRun(',"color":');
  static final JsonRun _includeInTotalKey = JsonRun(',"includeInTotal":');
  static final JsonRun _isDefaultKey = JsonRun(',"isDefault":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => CreateAccount;

  @override
  String get name => 'CreateAccount';

  @override
  bool get usesRequiredWhen => false;

  @override
  CreateAccount? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // name: String
    Object? name = state.string(
      state.read(input, 'name', emptyToNull: true),
      path,
      'name',
      _messages,
      trim: true,
    );
    if (name == null || name is Undefined)
      state.required(path, 'name', _messages);
    // currency: String
    Object? currency = state.string(
      state.read(input, 'currency', emptyToNull: true),
      path,
      'currency',
      _messages,
      trim: true,
      textCase: 2,
    );
    if (currency == null || currency is Undefined)
      state.required(path, 'currency', _messages);
    // color: String
    Object? color = state.string(
      state.read(input, 'color', emptyToNull: true),
      path,
      'color',
      _messages,
      trim: true,
    );
    if (color == null || color is Undefined)
      state.required(path, 'color', _messages);
    // includeInTotal: bool?
    Object? includeInTotal = state.boolean(
      state.read(input, 'includeInTotal', emptyToNull: true),
      path,
      'includeInTotal',
      _messages,
    );
    // isDefault: bool?
    Object? isDefault = state.boolean(
      state.read(input, 'isDefault', emptyToNull: true),
      path,
      'isDefault',
      _messages,
    );
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (name is String) {
      if (!(name.runes.length >= 1 && name.runes.length <= 50)) {
        state.fail(
          path,
          'name',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          name,
          params: const <String, Object?>{'min': 1, 'max': 50},
          messages: _messages,
        );
      }
    }
    if (currency is String) {
      if (!(_r0.hasMatch(currency))) {
        state.fail(
          path,
          'currency',
          IssueCodes.regex,
          DefaultMessages.regex,
          currency,
          message: 'Expected a 3-letter currency code',
          messages: _messages,
        );
      }
    }
    if (color is String) {
      if (!(const HexColor().check(
        color,
        state.context(path, 'color', color),
      ))) {
        state.failRule(const HexColor(), path, 'color', color, _messages);
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return CreateAccount(
      name: name as String,
      currency: currency as String,
      color: color as String,
      includeInTotal: includeInTotal is Undefined
          ? null
          : includeInTotal as bool?,
      isDefault: isDefault is Undefined ? null : isDefault as bool?,
    );
  }

  @override
  CreateAccount fromMap(Map<String, dynamic> map) {
    return CreateAccount(
      name: map['name'] as String,
      currency: map['currency'] as String,
      color: map['color'] as String,
      includeInTotal: map['includeInTotal'] == null
          ? null
          : (map['includeInTotal'] as bool),
      isDefault: map['isDefault'] == null ? null : (map['isDefault'] as bool),
    );
  }

  @override
  Map<String, dynamic> toMap(CreateAccount dto) {
    return <String, dynamic>{
      'name': dto.name,
      'currency': dto.currency,
      'color': dto.color,
      'includeInTotal': dto.includeInTotal,
      'isDefault': dto.isDefault,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeCreateAccount(object as CreateAccount, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'CreateAccount',
      'properties': <String, dynamic>{
        'name': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 50,
          'description': 'Wallet name, e.g. "Cash" or "KBank".',
        },
        'currency': <String, dynamic>{
          'type': 'string',
          'pattern': '^(?:[A-Z]{3})\$',
          'description': '3-letter currency code, e.g. "THB" or "USD".',
        },
        'color': <String, dynamic>{
          'type': 'string',
          'description': 'Hex color, e.g. "#3b82f6".',
        },
        'includeInTotal': <String, dynamic>{
          'type': <dynamic>['boolean', 'null'],
          'description': 'Count this wallet in the total. Defaults to true.',
        },
        'isDefault': <String, dynamic>{
          'type': <dynamic>['boolean', 'null'],
          'description': 'Deprecated. Old clients only; maps onto every membership\'s default.',
        },
      },
      'required': <dynamic>['name', 'currency', 'color'],
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'color',
    ], const HexColor().toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [CreateAccount], as `toMap()` gives it.
void $writeCreateAccount(CreateAccount dto, JsonWriter writer) {
  writer.run(_$CreateAccountDto._nameKey);
  writer.string(dto.name);
  writer.run(_$CreateAccountDto._currencyKey);
  writer.string(dto.currency);
  writer.run(_$CreateAccountDto._colorKey);
  writer.string(dto.color);
  writer.run(_$CreateAccountDto._includeInTotalKey);
  writer.boolean(dto.includeInTotal);
  writer.run(_$CreateAccountDto._isDefaultKey);
  writer.boolean(dto.isDefault);
  writer.run(_$CreateAccountDto._end);
}

/// The checks, the converter and the JSON Schema of [UpdateAccount].
const DtoSchema<UpdateAccount> $UpdateAccountDto = _$UpdateAccountDto();

class _$UpdateAccountDto extends DtoSchema<UpdateAccount>
    implements JsonObjectWriter {
  const _$UpdateAccountDto();

  static const Map<String, String> _messages = <String, String>{};

  static final RegExp _r0 = RegExp('^(?:[A-Z]{3})\$');
  static final JsonRun _accountIdKey = JsonRun('{"accountId":');
  static final JsonRun _nameKey = JsonRun(',"name":');
  static final JsonRun _currencyKey = JsonRun(',"currency":');
  static final JsonRun _colorKey = JsonRun(',"color":');
  static final JsonRun _includeInTotalKey = JsonRun(',"includeInTotal":');
  static final JsonRun _isDefaultKey = JsonRun(',"isDefault":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => UpdateAccount;

  @override
  String get name => 'UpdateAccount';

  @override
  bool get usesRequiredWhen => false;

  @override
  UpdateAccount? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // accountId: int?
    Object? accountId = state.integer(
      state.read(input, 'accountId', emptyToNull: true),
      path,
      'accountId',
      _messages,
    );
    // name: String?
    Object? name = state.string(
      state.read(input, 'name', emptyToNull: true),
      path,
      'name',
      _messages,
      trim: true,
    );
    // currency: String?
    Object? currency = state.string(
      state.read(input, 'currency', emptyToNull: true),
      path,
      'currency',
      _messages,
      trim: true,
      textCase: 2,
    );
    // color: String?
    Object? color = state.string(
      state.read(input, 'color', emptyToNull: true),
      path,
      'color',
      _messages,
      trim: true,
    );
    // includeInTotal: bool?
    Object? includeInTotal = state.boolean(
      state.read(input, 'includeInTotal', emptyToNull: true),
      path,
      'includeInTotal',
      _messages,
    );
    // isDefault: bool?
    Object? isDefault = state.boolean(
      state.read(input, 'isDefault', emptyToNull: true),
      path,
      'isDefault',
      _messages,
    );
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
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
    if (name is String) {
      if (!(name.runes.length >= 1 && name.runes.length <= 50)) {
        state.fail(
          path,
          'name',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          name,
          params: const <String, Object?>{'min': 1, 'max': 50},
          messages: _messages,
        );
      }
    }
    if (currency is String) {
      if (!(_r0.hasMatch(currency))) {
        state.fail(
          path,
          'currency',
          IssueCodes.regex,
          DefaultMessages.regex,
          currency,
          message: 'Expected a 3-letter currency code',
          messages: _messages,
        );
      }
    }
    if (color is String) {
      if (!(const HexColor().check(
        color,
        state.context(path, 'color', color),
      ))) {
        state.failRule(const HexColor(), path, 'color', color, _messages);
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return UpdateAccount(
      accountId: accountId is Undefined ? null : accountId as int?,
      name: name is Undefined ? null : name as String?,
      currency: currency is Undefined ? null : currency as String?,
      color: color is Undefined ? null : color as String?,
      includeInTotal: includeInTotal is Undefined
          ? null
          : includeInTotal as bool?,
      isDefault: isDefault is Undefined ? null : isDefault as bool?,
    );
  }

  @override
  UpdateAccount fromMap(Map<String, dynamic> map) {
    return UpdateAccount(
      accountId: map['accountId'] == null
          ? null
          : ((map['accountId'] as num).toInt()),
      name: map['name'] == null ? null : (map['name'] as String),
      currency: map['currency'] == null ? null : (map['currency'] as String),
      color: map['color'] == null ? null : (map['color'] as String),
      includeInTotal: map['includeInTotal'] == null
          ? null
          : (map['includeInTotal'] as bool),
      isDefault: map['isDefault'] == null ? null : (map['isDefault'] as bool),
    );
  }

  @override
  Map<String, dynamic> toMap(UpdateAccount dto) {
    return <String, dynamic>{
      'accountId': dto.accountId,
      'name': dto.name,
      'currency': dto.currency,
      'color': dto.color,
      'includeInTotal': dto.includeInTotal,
      'isDefault': dto.isDefault,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeUpdateAccount(object as UpdateAccount, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'UpdateAccount',
      'properties': <String, dynamic>{
        'accountId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Wallet ID (see list_wallets). Needed by the MCP tools; HTTP takes it from the URL.',
        },
        'name': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'minLength': 1,
          'maxLength': 50,
          'description': 'New name.',
        },
        'currency': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'pattern': '^(?:[A-Z]{3})\$',
          'description':
              'New currency. 3-letter currency code, e.g. "THB" or "USD".',
        },
        'color': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'description': 'New color. Hex color, e.g. "#3b82f6".',
        },
        'includeInTotal': <String, dynamic>{
          'type': <dynamic>['boolean', 'null'],
          'description': 'Count this wallet in the total.',
        },
        'isDefault': <String, dynamic>{
          'type': <dynamic>['boolean', 'null'],
          'description': 'Deprecated. Old clients only; maps onto every membership\'s default.',
        },
      },
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'color',
    ], const HexColor().toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [UpdateAccount], as `toMap()` gives it.
void $writeUpdateAccount(UpdateAccount dto, JsonWriter writer) {
  writer.run(_$UpdateAccountDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$UpdateAccountDto._nameKey);
  writer.string(dto.name);
  writer.run(_$UpdateAccountDto._currencyKey);
  writer.string(dto.currency);
  writer.run(_$UpdateAccountDto._colorKey);
  writer.string(dto.color);
  writer.run(_$UpdateAccountDto._includeInTotalKey);
  writer.boolean(dto.includeInTotal);
  writer.run(_$UpdateAccountDto._isDefaultKey);
  writer.boolean(dto.isDefault);
  writer.run(_$UpdateAccountDto._end);
}

/// The checks, the converter and the JSON Schema of [CreateEntry].
const DtoSchema<CreateEntry> $CreateEntryDto = _$CreateEntryDto();

class _$CreateEntryDto extends DtoSchema<CreateEntry>
    implements JsonObjectWriter {
  const _$CreateEntryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _accountIdKey = JsonRun('{"accountId":');
  static final JsonRun _amountKey = JsonRun(',"amount":');
  static final JsonRun _occurredOnKey = JsonRun(',"occurredOn":');
  static final JsonRun _noteKey = JsonRun(',"note":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => CreateEntry;

  @override
  String get name => 'CreateEntry';

  @override
  bool get usesRequiredWhen => false;

  @override
  CreateEntry? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // accountId: int?
    Object? accountId = state.integer(
      state.read(input, 'accountId', emptyToNull: true),
      path,
      'accountId',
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
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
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
    if (amount is num) {
      if (!(amount >= -10000000)) {
        state.fail(
          path,
          'amount',
          IssueCodes.min,
          DefaultMessages.min,
          amount,
          params: const <String, Object?>{'min': -10000000},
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
    if (state.issues.length != issuesBefore) return null;
    return CreateEntry(
      accountId: accountId is Undefined ? null : accountId as int?,
      amount: amount as num,
      occurredOn: occurredOn as String,
      note: note is Undefined ? null : note as String?,
    );
  }

  @override
  CreateEntry fromMap(Map<String, dynamic> map) {
    return CreateEntry(
      accountId: map['accountId'] == null
          ? null
          : ((map['accountId'] as num).toInt()),
      amount: map['amount'] as num,
      occurredOn: map['occurredOn'] as String,
      note: map['note'] == null ? null : (map['note'] as String),
    );
  }

  @override
  Map<String, dynamic> toMap(CreateEntry dto) {
    return <String, dynamic>{
      'accountId': dto.accountId,
      'amount': dto.amount,
      'occurredOn': dto.occurredOn,
      'note': dto.note,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeCreateEntry(object as CreateEntry, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'CreateEntry',
      'properties': <String, dynamic>{
        'accountId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Wallet ID (see list_wallets). Needed by the MCP tools; HTTP takes it from the URL.',
        },
        'amount': <String, dynamic>{
          'type': 'number',
          'minimum': -10000000,
          'maximum': 10000000,
          'description': 'Amount in dollars. Positive is money in, negative is money out. Not zero.',
        },
        'occurredOn': <String, dynamic>{
          'type': 'string',
          'description': 'Date in YYYY-MM-DD.',
        },
        'note': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'maxLength': 500,
          'description': 'Optional note.',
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

/// Writes the JSON of [CreateEntry], as `toMap()` gives it.
void $writeCreateEntry(CreateEntry dto, JsonWriter writer) {
  writer.run(_$CreateEntryDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$CreateEntryDto._amountKey);
  writer.value(dto.amount);
  writer.run(_$CreateEntryDto._occurredOnKey);
  writer.string(dto.occurredOn);
  writer.run(_$CreateEntryDto._noteKey);
  writer.string(dto.note);
  writer.run(_$CreateEntryDto._end);
}

/// The checks, the converter and the JSON Schema of [UpdateEntry].
const DtoSchema<UpdateEntry> $UpdateEntryDto = _$UpdateEntryDto();

class _$UpdateEntryDto extends DtoSchema<UpdateEntry>
    implements JsonObjectWriter {
  const _$UpdateEntryDto();

  static const Map<String, String> _messages = <String, String>{};

  @override
  Type get type => UpdateEntry;

  @override
  String get name => 'UpdateEntry';

  @override
  bool get usesRequiredWhen => false;

  @override
  UpdateEntry? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // accountId: int?
    Object? accountId = state.integer(
      state.read(input, 'accountId', emptyToNull: true),
      path,
      'accountId',
      _messages,
    );
    // entryId: int?
    Object? entryId = state.integer(
      state.read(input, 'entryId', emptyToNull: true),
      path,
      'entryId',
      _messages,
    );
    // toAccountId: int?
    Object? toAccountId = state.integer(
      state.read(input, 'toAccountId', emptyToNull: true),
      path,
      'toAccountId',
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
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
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
    if (entryId is int) {
      if (!(entryId > 0)) {
        state.fail(
          path,
          'entryId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          entryId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (toAccountId is int) {
      if (!(toAccountId > 0)) {
        state.fail(
          path,
          'toAccountId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          toAccountId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (amount is num) {
      if (!(amount >= -10000000)) {
        state.fail(
          path,
          'amount',
          IssueCodes.min,
          DefaultMessages.min,
          amount,
          params: const <String, Object?>{'min': -10000000},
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
    if (state.issues.length != issuesBefore) return null;
    return UpdateEntry(
      accountId: accountId is Undefined ? null : accountId as int?,
      entryId: entryId is Undefined ? null : entryId as int?,
      toAccountId: toAccountId is Undefined ? null : toAccountId as int?,
      amount: amount is Undefined ? null : amount as num?,
      occurredOn: occurredOn is Undefined ? null : occurredOn as String?,
      note: note is Undefined
          ? const Maybe<String?>.missing()
          : Maybe<String?>(note as String?),
    );
  }

  @override
  UpdateEntry fromMap(Map<String, dynamic> map) {
    return UpdateEntry(
      accountId: map['accountId'] == null
          ? null
          : ((map['accountId'] as num).toInt()),
      entryId: map['entryId'] == null
          ? null
          : ((map['entryId'] as num).toInt()),
      toAccountId: map['toAccountId'] == null
          ? null
          : ((map['toAccountId'] as num).toInt()),
      amount: map['amount'] == null ? null : (map['amount'] as num),
      occurredOn: map['occurredOn'] == null
          ? null
          : (map['occurredOn'] as String),
      note: map.containsKey('note')
          ? Maybe<String?>(map['note'] == null ? null : (map['note'] as String))
          : const Maybe<String?>.missing(),
    );
  }

  @override
  Map<String, dynamic> toMap(UpdateEntry dto) {
    return <String, dynamic>{
      'accountId': dto.accountId,
      'entryId': dto.entryId,
      'toAccountId': dto.toAccountId,
      'amount': dto.amount,
      'occurredOn': dto.occurredOn,
      if (dto.note case Maybe<String?>(isPresent: true, value: String? note))
        'note': note,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeUpdateEntry(object as UpdateEntry, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'UpdateEntry',
      'properties': <String, dynamic>{
        'accountId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Wallet ID (see list_wallets). Needed by the MCP tools; HTTP takes it from the URL.',
        },
        'entryId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Entry ID (see list_wallet_entries). ID of the item (see the matching list tool). Needed by the MCP tools; HTTP takes it from the URL.',
        },
        'toAccountId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Move the entry to this wallet (see list_wallets). The amount number stays the same, also when the currency is different.',
        },
        'amount': <String, dynamic>{
          'type': <dynamic>['number', 'null'],
          'minimum': -10000000,
          'maximum': 10000000,
          'description': 'New signed amount in dollars. Not zero. A positive amount on an entry from an expense unlinks it: the expense stays, paid from no wallet.',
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
      },
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'occurredOn',
    ], const DateFormatted('Y-m-d').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [UpdateEntry], as `toMap()` gives it.
void $writeUpdateEntry(UpdateEntry dto, JsonWriter writer) {
  writer.startObject();
  writer.key('accountId');
  writer.integer(dto.accountId);
  writer.key('entryId');
  writer.integer(dto.entryId);
  writer.key('toAccountId');
  writer.integer(dto.toAccountId);
  writer.key('amount');
  writer.value(dto.amount);
  writer.key('occurredOn');
  writer.string(dto.occurredOn);
  if (dto.note case Maybe<String?>(isPresent: true, value: String? note)) {
    writer.key('note');
    writer.string(note);
  }
  writer.endObject();
}

/// The checks, the converter and the JSON Schema of [SetAccountOrder].
const DtoSchema<SetAccountOrder> $SetAccountOrderDto = _$SetAccountOrderDto();

class _$SetAccountOrderDto extends DtoSchema<SetAccountOrder>
    implements JsonObjectWriter {
  const _$SetAccountOrderDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _idsKey = JsonRun('{"ids":[');
  static final JsonRun _end = JsonRun(']}');

  @override
  Type get type => SetAccountOrder;

  @override
  String get name => 'SetAccountOrder';

  @override
  bool get usesRequiredWhen => false;

  @override
  SetAccountOrder? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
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
    return SetAccountOrder(ids: ids as List<int>);
  }

  @override
  SetAccountOrder fromMap(Map<String, dynamic> map) {
    return SetAccountOrder(
      ids: <int>[
        for (Object? x0 in map['ids'] as List<dynamic>) (x0 as num).toInt(),
      ],
    );
  }

  @override
  Map<String, dynamic> toMap(SetAccountOrder dto) {
    return <String, dynamic>{'ids': dto.ids};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeSetAccountOrder(object as SetAccountOrder, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'SetAccountOrder',
      'properties': <String, dynamic>{
        'ids': <String, dynamic>{
          'type': 'array',
          'items': <String, dynamic>{'type': 'integer'},
        },
      },
      'required': <dynamic>['ids'],
    };
  }
}

/// Writes the JSON of [SetAccountOrder], as `toMap()` gives it.
void $writeSetAccountOrder(SetAccountOrder dto, JsonWriter writer) {
  writer.run(_$SetAccountOrderDto._idsKey);
  {
    List<int> ids = dto.ids;
    for (int i = 0; i < ids.length; i++) {
      if (i > 0) writer.run(JsonRun.comma);
      writer.integer(ids[i]);
    }
  }
  writer.run(_$SetAccountOrderDto._end);
}

/// The checks, the converter and the JSON Schema of [Transfer].
const DtoSchema<Transfer> $TransferDto = _$TransferDto();

class _$TransferDto extends DtoSchema<Transfer> implements JsonObjectWriter {
  const _$TransferDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _fromAccountIdKey = JsonRun('{"fromAccountId":');
  static final JsonRun _toAccountIdKey = JsonRun(',"toAccountId":');
  static final JsonRun _amountKey = JsonRun(',"amount":');
  static final JsonRun _toAmountKey = JsonRun(',"toAmount":');
  static final JsonRun _occurredOnKey = JsonRun(',"occurredOn":');
  static final JsonRun _noteKey = JsonRun(',"note":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => Transfer;

  @override
  String get name => 'Transfer';

  @override
  bool get usesRequiredWhen => false;

  @override
  Transfer? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // fromAccountId: int
    Object? fromAccountId = state.integer(
      state.read(input, 'fromAccountId', emptyToNull: true),
      path,
      'fromAccountId',
      _messages,
    );
    if (fromAccountId == null || fromAccountId is Undefined)
      state.required(path, 'fromAccountId', _messages);
    // toAccountId: int
    Object? toAccountId = state.integer(
      state.read(input, 'toAccountId', emptyToNull: true),
      path,
      'toAccountId',
      _messages,
    );
    if (toAccountId == null || toAccountId is Undefined)
      state.required(path, 'toAccountId', _messages);
    // amount: num
    Object? amount = state.number(
      state.read(input, 'amount', emptyToNull: true),
      path,
      'amount',
      _messages,
    );
    if (amount == null || amount is Undefined)
      state.required(path, 'amount', _messages);
    // toAmount: num?
    Object? toAmount = state.number(
      state.read(input, 'toAmount', emptyToNull: true),
      path,
      'toAmount',
      _messages,
    );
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
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (fromAccountId is int) {
      if (!(fromAccountId > 0)) {
        state.fail(
          path,
          'fromAccountId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          fromAccountId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (toAccountId is int) {
      if (!(toAccountId > 0)) {
        state.fail(
          path,
          'toAccountId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          toAccountId,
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
    if (toAmount is num) {
      if (!(toAmount >= 0.01)) {
        state.fail(
          path,
          'toAmount',
          IssueCodes.min,
          DefaultMessages.min,
          toAmount,
          params: const <String, Object?>{'min': 0.01},
          messages: _messages,
        );
      } else if (!(toAmount <= 10000000)) {
        state.fail(
          path,
          'toAmount',
          IssueCodes.max,
          DefaultMessages.max,
          toAmount,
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
    if (state.issues.length != issuesBefore) return null;
    return Transfer(
      fromAccountId: fromAccountId as int,
      toAccountId: toAccountId as int,
      amount: amount as num,
      toAmount: toAmount is Undefined ? null : toAmount as num?,
      occurredOn: occurredOn as String,
      note: note is Undefined ? null : note as String?,
    );
  }

  @override
  Transfer fromMap(Map<String, dynamic> map) {
    return Transfer(
      fromAccountId: (map['fromAccountId'] as num).toInt(),
      toAccountId: (map['toAccountId'] as num).toInt(),
      amount: map['amount'] as num,
      toAmount: map['toAmount'] == null ? null : (map['toAmount'] as num),
      occurredOn: map['occurredOn'] as String,
      note: map['note'] == null ? null : (map['note'] as String),
    );
  }

  @override
  Map<String, dynamic> toMap(Transfer dto) {
    return <String, dynamic>{
      'fromAccountId': dto.fromAccountId,
      'toAccountId': dto.toAccountId,
      'amount': dto.amount,
      'toAmount': dto.toAmount,
      'occurredOn': dto.occurredOn,
      'note': dto.note,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeTransfer(object as Transfer, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'Transfer',
      'properties': <String, dynamic>{
        'fromAccountId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Wallet the money leaves (see list_wallets).',
        },
        'toAccountId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Wallet the money arrives in (see list_wallets).',
        },
        'amount': <String, dynamic>{
          'type': 'number',
          'minimum': 0.01,
          'maximum': 10000000,
          'description':
              'Amount leaving, in the currency of the source wallet.',
        },
        'toAmount': <String, dynamic>{
          'type': <dynamic>['number', 'null'],
          'minimum': 0.01,
          'maximum': 10000000,
          'description': 'Amount arriving, in the currency of the target wallet. Only for wallets in different currencies. Defaults to amount.',
        },
        'occurredOn': <String, dynamic>{
          'type': 'string',
          'description': 'Date in YYYY-MM-DD.',
        },
        'note': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'maxLength': 500,
          'description': 'Optional note.',
        },
      },
      'required': <dynamic>[
        'fromAccountId',
        'toAccountId',
        'amount',
        'occurredOn',
      ],
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'occurredOn',
    ], const DateFormatted('Y-m-d').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [Transfer], as `toMap()` gives it.
void $writeTransfer(Transfer dto, JsonWriter writer) {
  writer.run(_$TransferDto._fromAccountIdKey);
  writer.integer(dto.fromAccountId);
  writer.run(_$TransferDto._toAccountIdKey);
  writer.integer(dto.toAccountId);
  writer.run(_$TransferDto._amountKey);
  writer.value(dto.amount);
  writer.run(_$TransferDto._toAmountKey);
  writer.value(dto.toAmount);
  writer.run(_$TransferDto._occurredOnKey);
  writer.string(dto.occurredOn);
  writer.run(_$TransferDto._noteKey);
  writer.string(dto.note);
  writer.run(_$TransferDto._end);
}

/// The checks, the converter and the JSON Schema of [AdjustBalance].
const DtoSchema<AdjustBalance> $AdjustBalanceDto = _$AdjustBalanceDto();

class _$AdjustBalanceDto extends DtoSchema<AdjustBalance>
    implements JsonObjectWriter {
  const _$AdjustBalanceDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _accountIdKey = JsonRun('{"accountId":');
  static final JsonRun _balanceKey = JsonRun(',"balance":');
  static final JsonRun _occurredOnKey = JsonRun(',"occurredOn":');
  static final JsonRun _noteKey = JsonRun(',"note":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => AdjustBalance;

  @override
  String get name => 'AdjustBalance';

  @override
  bool get usesRequiredWhen => false;

  @override
  AdjustBalance? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // accountId: int?
    Object? accountId = state.integer(
      state.read(input, 'accountId', emptyToNull: true),
      path,
      'accountId',
      _messages,
    );
    // balance: num
    Object? balance = state.number(
      state.read(input, 'balance', emptyToNull: true),
      path,
      'balance',
      _messages,
    );
    if (balance == null || balance is Undefined)
      state.required(path, 'balance', _messages);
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
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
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
    if (balance is num) {
      if (!(balance >= -10000000)) {
        state.fail(
          path,
          'balance',
          IssueCodes.min,
          DefaultMessages.min,
          balance,
          params: const <String, Object?>{'min': -10000000},
          messages: _messages,
        );
      } else if (!(balance <= 10000000)) {
        state.fail(
          path,
          'balance',
          IssueCodes.max,
          DefaultMessages.max,
          balance,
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
    if (state.issues.length != issuesBefore) return null;
    return AdjustBalance(
      accountId: accountId is Undefined ? null : accountId as int?,
      balance: balance as num,
      occurredOn: occurredOn as String,
      note: note is Undefined ? null : note as String?,
    );
  }

  @override
  AdjustBalance fromMap(Map<String, dynamic> map) {
    return AdjustBalance(
      accountId: map['accountId'] == null
          ? null
          : ((map['accountId'] as num).toInt()),
      balance: map['balance'] as num,
      occurredOn: map['occurredOn'] as String,
      note: map['note'] == null ? null : (map['note'] as String),
    );
  }

  @override
  Map<String, dynamic> toMap(AdjustBalance dto) {
    return <String, dynamic>{
      'accountId': dto.accountId,
      'balance': dto.balance,
      'occurredOn': dto.occurredOn,
      'note': dto.note,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeAdjustBalance(object as AdjustBalance, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'AdjustBalance',
      'properties': <String, dynamic>{
        'accountId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Wallet ID (see list_wallets). Needed by the MCP tools; HTTP takes it from the URL.',
        },
        'balance': <String, dynamic>{
          'type': 'number',
          'minimum': -10000000,
          'maximum': 10000000,
          'description': 'The balance it should have, in dollars. May be negative (credit cards). The difference is booked as one entry.',
        },
        'occurredOn': <String, dynamic>{
          'type': 'string',
          'description': 'Date in YYYY-MM-DD.',
        },
        'note': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'maxLength': 500,
          'description': 'Optional note. Defaults to "Balance adjustment".',
        },
      },
      'required': <dynamic>['balance', 'occurredOn'],
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'occurredOn',
    ], const DateFormatted('Y-m-d').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [AdjustBalance], as `toMap()` gives it.
void $writeAdjustBalance(AdjustBalance dto, JsonWriter writer) {
  writer.run(_$AdjustBalanceDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$AdjustBalanceDto._balanceKey);
  writer.value(dto.balance);
  writer.run(_$AdjustBalanceDto._occurredOnKey);
  writer.string(dto.occurredOn);
  writer.run(_$AdjustBalanceDto._noteKey);
  writer.string(dto.note);
  writer.run(_$AdjustBalanceDto._end);
}

/// The checks, the converter and the JSON Schema of [SetDefaultAccount].
const DtoSchema<SetDefaultAccount> $SetDefaultAccountDto =
    _$SetDefaultAccountDto();

class _$SetDefaultAccountDto extends DtoSchema<SetDefaultAccount>
    implements JsonObjectWriter {
  const _$SetDefaultAccountDto();

  static const Map<String, String> _messages = <String, String>{};

  @override
  Type get type => SetDefaultAccount;

  @override
  String get name => 'SetDefaultAccount';

  @override
  bool get hasChecks => true;

  @override
  bool get usesRequiredWhen => false;

  @override
  SetDefaultAccount? convert(Object? input, DtoState state, List<Object> path) {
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
    return SetDefaultAccount(
      groupId: groupId is Undefined ? null : groupId as int?,
      accountId: accountId is Undefined
          ? const Maybe<int?>.missing()
          : Maybe<int?>(accountId as int?),
    );
  }

  @override
  void crossCheck(SetDefaultAccount dto, DtoState state, List<Object> path) {
    dto.validate(DtoErrors(state, path));
  }

  @override
  SetDefaultAccount fromMap(Map<String, dynamic> map) {
    return SetDefaultAccount(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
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
  Map<String, dynamic> toMap(SetDefaultAccount dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      if (dto.accountId case Maybe<int?>(
        isPresent: true,
        value: int? accountId,
      ))
        'accountId': accountId,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeSetDefaultAccount(object as SetDefaultAccount, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'SetDefaultAccount',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'accountId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Wallet that new expenses in this group are paid from (see list_wallets). Pass null to clear it.',
        },
      },
    };
  }
}

/// Writes the JSON of [SetDefaultAccount], as `toMap()` gives it.
void $writeSetDefaultAccount(SetDefaultAccount dto, JsonWriter writer) {
  writer.startObject();
  writer.key('groupId');
  writer.integer(dto.groupId);
  if (dto.accountId case Maybe<int?>(isPresent: true, value: int? accountId)) {
    writer.key('accountId');
    writer.integer(accountId);
  }
  writer.endObject();
}

/// The checks, the converter and the JSON Schema of [PageQuery].
const DtoSchema<PageQuery> $PageQueryDto = _$PageQueryDto();

class _$PageQueryDto extends DtoSchema<PageQuery> implements JsonObjectWriter {
  const _$PageQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _accountIdKey = JsonRun('{"accountId":');
  static final JsonRun _limitKey = JsonRun(',"limit":');
  static final JsonRun _offsetKey = JsonRun(',"offset":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => PageQuery;

  @override
  String get name => 'PageQuery';

  @override
  Source get source => Source.query;

  @override
  bool get usesRequiredWhen => false;

  @override
  PageQuery? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // accountId: int?
    Object? accountId = state.integer(
      state.read(input, 'accountId'),
      path,
      'accountId',
      _messages,
    );
    // limit: num?
    int limitIssuesBefore = state.issues.length;
    Object? limit = state.number(
      state.read(input, 'limit'),
      path,
      'limit',
      _messages,
    );
    if (state.dropIssuesAfter(limitIssuesBefore)) limit = undefined;
    // offset: num
    int offsetIssuesBefore = state.issues.length;
    Object? offset = state.number(
      state.read(input, 'offset'),
      path,
      'offset',
      _messages,
    );
    if (offset == null) state.required(path, 'offset', _messages);
    if (state.dropIssuesAfter(offsetIssuesBefore)) offset = undefined;
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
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
    int limitIssuesBeforeRules = state.issues.length;
    if (limit is num) {
      if (!(!const <num>{0}.contains(limit))) {
        state.fail(
          path,
          'limit',
          IssueCodes.notIn,
          DefaultMessages.notIn,
          limit,
          messages: _messages,
        );
      }
    }
    if (state.dropIssuesAfter(limitIssuesBeforeRules)) limit = undefined;
    if (state.issues.length != issuesBefore) return null;
    return PageQuery(
      accountId: accountId is Undefined ? null : accountId as int?,
      limit: limit is Undefined ? null : limit as num?,
      offset: offset is Undefined ? 0 : offset as num,
    );
  }

  @override
  PageQuery fromMap(Map<String, dynamic> map) {
    return PageQuery(
      accountId: map['accountId'] == null
          ? null
          : ((map['accountId'] as num).toInt()),
      limit: map['limit'] == null ? null : (map['limit'] as num),
      offset: map.containsKey('offset') ? map['offset'] as num : 0,
    );
  }

  @override
  Map<String, dynamic> toMap(PageQuery dto) {
    return <String, dynamic>{
      'accountId': dto.accountId,
      'limit': dto.limit,
      'offset': dto.offset,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writePageQuery(object as PageQuery, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'PageQuery',
      'properties': <String, dynamic>{
        'accountId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description':
              'Wallet ID, for list_wallet_entries (see list_wallets).',
        },
        'limit': <String, dynamic>{
          'type': <dynamic>['number', 'null'],
          'not': <String, dynamic>{
            'enum': <dynamic>[0],
          },
          'description': 'How many entries, newest first. At most 500.',
        },
        'offset': <String, dynamic>{
          'type': 'number',
          'description': 'How many entries to skip. Defaults to 0.',
          'default': 0,
        },
      },
    };
  }
}

/// Writes the JSON of [PageQuery], as `toMap()` gives it.
void $writePageQuery(PageQuery dto, JsonWriter writer) {
  writer.run(_$PageQueryDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$PageQueryDto._limitKey);
  writer.value(dto.limit);
  writer.run(_$PageQueryDto._offsetKey);
  writer.value(dto.offset);
  writer.run(_$PageQueryDto._end);
}

/// The checks, the converter and the JSON Schema of [HistoryQuery].
const DtoSchema<HistoryQuery> $HistoryQueryDto = _$HistoryQueryDto();

class _$HistoryQueryDto extends DtoSchema<HistoryQuery>
    implements JsonObjectWriter {
  const _$HistoryQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _daysKey = JsonRun('{"days":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => HistoryQuery;

  @override
  String get name => 'HistoryQuery';

  @override
  Source get source => Source.query;

  @override
  bool get usesRequiredWhen => false;

  @override
  HistoryQuery? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // days: num
    int daysIssuesBefore = state.issues.length;
    Object? days = state.number(
      state.read(input, 'days'),
      path,
      'days',
      _messages,
    );
    if (days == null) state.required(path, 'days', _messages);
    if (state.dropIssuesAfter(daysIssuesBefore)) days = undefined;
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    int daysIssuesBeforeRules = state.issues.length;
    if (days is num) {
      if (!(!const <num>{0}.contains(days))) {
        state.fail(
          path,
          'days',
          IssueCodes.notIn,
          DefaultMessages.notIn,
          days,
          messages: _messages,
        );
      }
    }
    if (state.dropIssuesAfter(daysIssuesBeforeRules)) days = undefined;
    if (state.issues.length != issuesBefore) return null;
    return HistoryQuery(
      days: days is Undefined ? balanceHistoryDefaultDays : days as num,
    );
  }

  @override
  HistoryQuery fromMap(Map<String, dynamic> map) {
    return HistoryQuery(
      days: map.containsKey('days')
          ? map['days'] as num
          : balanceHistoryDefaultDays,
    );
  }

  @override
  Map<String, dynamic> toMap(HistoryQuery dto) {
    return <String, dynamic>{'days': dto.days};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeHistoryQuery(object as HistoryQuery, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'HistoryQuery',
      'properties': <String, dynamic>{
        'days': <String, dynamic>{
          'type': 'number',
          'not': <String, dynamic>{
            'enum': <dynamic>[0],
          },
          'description': 'How many days back, 1 to 365. Defaults to 30.',
          'default': 30,
        },
      },
    };
  }
}

/// Writes the JSON of [HistoryQuery], as `toMap()` gives it.
void $writeHistoryQuery(HistoryQuery dto, JsonWriter writer) {
  writer.run(_$HistoryQueryDto._daysKey);
  writer.value(dto.days);
  writer.run(_$HistoryQueryDto._end);
}

/// The checks, the converter and the JSON Schema of [TotalQuery].
const DtoSchema<TotalQuery> $TotalQueryDto = _$TotalQueryDto();

class _$TotalQueryDto extends DtoSchema<TotalQuery>
    implements JsonObjectWriter {
  const _$TotalQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _currencyKey = JsonRun('{"currency":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => TotalQuery;

  @override
  String get name => 'TotalQuery';

  @override
  Source get source => Source.query;

  @override
  bool get usesRequiredWhen => false;

  @override
  TotalQuery? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // currency: String
    Object? currency = state.string(
      state.read(input, 'currency'),
      path,
      'currency',
      _messages,
    );
    if (currency == null) state.required(path, 'currency', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (state.issues.length != issuesBefore) return null;
    return TotalQuery(
      currency: currency is Undefined
          ? defaultTotalCurrency
          : currency as String,
    );
  }

  @override
  TotalQuery fromMap(Map<String, dynamic> map) {
    return TotalQuery(
      currency: map.containsKey('currency')
          ? map['currency'] as String
          : defaultTotalCurrency,
    );
  }

  @override
  Map<String, dynamic> toMap(TotalQuery dto) {
    return <String, dynamic>{'currency': dto.currency};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeTotalQuery(object as TotalQuery, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'TotalQuery',
      'properties': <String, dynamic>{
        'currency': <String, dynamic>{
          'type': 'string',
          'description': 'Currency of the total. 3-letter currency code, e.g. "THB" or "USD". Defaults to THB.',
          'default': 'THB',
        },
      },
    };
  }
}

/// Writes the JSON of [TotalQuery], as `toMap()` gives it.
void $writeTotalQuery(TotalQuery dto, JsonWriter writer) {
  writer.run(_$TotalQueryDto._currencyKey);
  writer.string(dto.currency);
  writer.run(_$TotalQueryDto._end);
}

/// The checks, the converter and the JSON Schema of [FxQuery].
const DtoSchema<FxQuery> $FxQueryDto = _$FxQueryDto();

class _$FxQueryDto extends DtoSchema<FxQuery> implements JsonObjectWriter {
  const _$FxQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _baseKey = JsonRun('{"base":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => FxQuery;

  @override
  String get name => 'FxQuery';

  @override
  Source get source => Source.query;

  @override
  bool get usesRequiredWhen => false;

  @override
  FxQuery? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // base: String
    Object? base = state.string(
      state.read(input, 'base'),
      path,
      'base',
      _messages,
    );
    if (base == null) state.required(path, 'base', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (state.issues.length != issuesBefore) return null;
    return FxQuery(base: base is Undefined ? defaultFxBase : base as String);
  }

  @override
  FxQuery fromMap(Map<String, dynamic> map) {
    return FxQuery(
      base: map.containsKey('base') ? map['base'] as String : defaultFxBase,
    );
  }

  @override
  Map<String, dynamic> toMap(FxQuery dto) {
    return <String, dynamic>{'base': dto.base};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeFxQuery(object as FxQuery, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'FxQuery',
      'properties': <String, dynamic>{
        'base': <String, dynamic>{
          'type': 'string',
          'description': 'Base currency of the rates. 3-letter currency code, e.g. "THB" or "USD". Defaults to USD.',
          'default': 'USD',
        },
      },
    };
  }
}

/// Writes the JSON of [FxQuery], as `toMap()` gives it.
void $writeFxQuery(FxQuery dto, JsonWriter writer) {
  writer.run(_$FxQueryDto._baseKey);
  writer.string(dto.base);
  writer.run(_$FxQueryDto._end);
}

/// The checks, the converter and the JSON Schema of [AccountRef].
const DtoSchema<AccountRef> $AccountRefDto = _$AccountRefDto();

class _$AccountRefDto extends DtoSchema<AccountRef>
    implements JsonObjectWriter {
  const _$AccountRefDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _accountIdKey = JsonRun('{"accountId":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => AccountRef;

  @override
  String get name => 'AccountRef';

  @override
  bool get usesRequiredWhen => false;

  @override
  AccountRef? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // accountId: int
    Object? accountId = state.integer(
      state.read(input, 'accountId'),
      path,
      'accountId',
      _messages,
    );
    if (accountId == null || accountId is Undefined)
      state.required(path, 'accountId', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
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
    return AccountRef(accountId: accountId as int);
  }

  @override
  AccountRef fromMap(Map<String, dynamic> map) {
    return AccountRef(accountId: (map['accountId'] as num).toInt());
  }

  @override
  Map<String, dynamic> toMap(AccountRef dto) {
    return <String, dynamic>{'accountId': dto.accountId};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeAccountRef(object as AccountRef, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'AccountRef',
      'properties': <String, dynamic>{
        'accountId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Wallet ID (see list_wallets). Needed by the MCP tools; HTTP takes it from the URL.',
        },
      },
      'required': <dynamic>['accountId'],
    };
  }
}

/// Writes the JSON of [AccountRef], as `toMap()` gives it.
void $writeAccountRef(AccountRef dto, JsonWriter writer) {
  writer.run(_$AccountRefDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$AccountRefDto._end);
}

/// The checks, the converter and the JSON Schema of [AccountMemberRef].
const DtoSchema<AccountMemberRef> $AccountMemberRefDto =
    _$AccountMemberRefDto();

class _$AccountMemberRefDto extends DtoSchema<AccountMemberRef>
    implements JsonObjectWriter {
  const _$AccountMemberRefDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _accountIdKey = JsonRun('{"accountId":');
  static final JsonRun _memberIdKey = JsonRun(',"memberId":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => AccountMemberRef;

  @override
  String get name => 'AccountMemberRef';

  @override
  bool get usesRequiredWhen => false;

  @override
  AccountMemberRef? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // accountId: int
    Object? accountId = state.integer(
      state.read(input, 'accountId'),
      path,
      'accountId',
      _messages,
    );
    if (accountId == null || accountId is Undefined)
      state.required(path, 'accountId', _messages);
    // memberId: int
    Object? memberId = state.integer(
      state.read(input, 'memberId'),
      path,
      'memberId',
      _messages,
    );
    if (memberId == null || memberId is Undefined)
      state.required(path, 'memberId', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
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
    if (memberId is int) {
      if (!(memberId > 0)) {
        state.fail(
          path,
          'memberId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          memberId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return AccountMemberRef(
      accountId: accountId as int,
      memberId: memberId as int,
    );
  }

  @override
  AccountMemberRef fromMap(Map<String, dynamic> map) {
    return AccountMemberRef(
      accountId: (map['accountId'] as num).toInt(),
      memberId: (map['memberId'] as num).toInt(),
    );
  }

  @override
  Map<String, dynamic> toMap(AccountMemberRef dto) {
    return <String, dynamic>{
      'accountId': dto.accountId,
      'memberId': dto.memberId,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeAccountMemberRef(object as AccountMemberRef, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'AccountMemberRef',
      'properties': <String, dynamic>{
        'accountId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Wallet ID (see list_wallets). Needed by the MCP tools; HTTP takes it from the URL.',
        },
        'memberId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Member ID (see list_wallet_members).',
        },
      },
      'required': <dynamic>['accountId', 'memberId'],
    };
  }
}

/// Writes the JSON of [AccountMemberRef], as `toMap()` gives it.
void $writeAccountMemberRef(AccountMemberRef dto, JsonWriter writer) {
  writer.run(_$AccountMemberRefDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$AccountMemberRefDto._memberIdKey);
  writer.integer(dto.memberId);
  writer.run(_$AccountMemberRefDto._end);
}

/// The checks, the converter and the JSON Schema of [EntryRef].
const DtoSchema<EntryRef> $EntryRefDto = _$EntryRefDto();

class _$EntryRefDto extends DtoSchema<EntryRef> implements JsonObjectWriter {
  const _$EntryRefDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _accountIdKey = JsonRun('{"accountId":');
  static final JsonRun _entryIdKey = JsonRun(',"entryId":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => EntryRef;

  @override
  String get name => 'EntryRef';

  @override
  bool get usesRequiredWhen => false;

  @override
  EntryRef? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // accountId: int
    Object? accountId = state.integer(
      state.read(input, 'accountId'),
      path,
      'accountId',
      _messages,
    );
    if (accountId == null || accountId is Undefined)
      state.required(path, 'accountId', _messages);
    // entryId: int
    Object? entryId = state.integer(
      state.read(input, 'entryId'),
      path,
      'entryId',
      _messages,
    );
    if (entryId == null || entryId is Undefined)
      state.required(path, 'entryId', _messages);
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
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
    if (entryId is int) {
      if (!(entryId > 0)) {
        state.fail(
          path,
          'entryId',
          IssueCodes.greaterThan,
          DefaultMessages.greaterThan,
          entryId,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return EntryRef(accountId: accountId as int, entryId: entryId as int);
  }

  @override
  EntryRef fromMap(Map<String, dynamic> map) {
    return EntryRef(
      accountId: (map['accountId'] as num).toInt(),
      entryId: (map['entryId'] as num).toInt(),
    );
  }

  @override
  Map<String, dynamic> toMap(EntryRef dto) {
    return <String, dynamic>{
      'accountId': dto.accountId,
      'entryId': dto.entryId,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeEntryRef(object as EntryRef, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'EntryRef',
      'properties': <String, dynamic>{
        'accountId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Wallet ID (see list_wallets). Needed by the MCP tools; HTTP takes it from the URL.',
        },
        'entryId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Entry ID (see list_wallet_entries).',
        },
      },
      'required': <dynamic>['accountId', 'entryId'],
    };
  }
}

/// Writes the JSON of [EntryRef], as `toMap()` gives it.
void $writeEntryRef(EntryRef dto, JsonWriter writer) {
  writer.run(_$EntryRefDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$EntryRefDto._entryIdKey);
  writer.integer(dto.entryId);
  writer.run(_$EntryRefDto._end);
}
