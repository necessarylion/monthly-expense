// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CreateGroup].
const DtoSchema<CreateGroup> $CreateGroupDto = _$CreateGroupDto();

class _$CreateGroupDto extends DtoSchema<CreateGroup>
    implements JsonObjectWriter {
  const _$CreateGroupDto();

  static const Map<String, String> _messages = <String, String>{};

  static final RegExp _r0 = RegExp('^(?:[A-Z]{3})\$');
  static final JsonRun _nameKey = JsonRun('{"name":');
  static final JsonRun _currencyKey = JsonRun(',"currency":');
  static final JsonRun _kindKey = JsonRun(',"kind":');
  static final JsonRun _tripStartKey = JsonRun(',"tripStart":');
  static final JsonRun _tripDaysKey = JsonRun(',"tripDays":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => CreateGroup;

  @override
  String get name => 'CreateGroup';

  @override
  bool get usesRequiredWhen => false;

  @override
  CreateGroup? convert(Object? input, DtoState state, List<Object> path) {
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
    // currency: String?
    Object? currency = state.string(
      state.read(input, 'currency', emptyToNull: true),
      path,
      'currency',
      _messages,
      trim: true,
      textCase: 2,
    );
    // kind: String?
    Object? kind = state.string(
      state.read(input, 'kind', emptyToNull: true),
      path,
      'kind',
      _messages,
    );
    // tripStart: String?
    Object? tripStart = state.string(
      state.read(input, 'tripStart', emptyToNull: true),
      path,
      'tripStart',
      _messages,
    );
    // tripDays: int?
    Object? tripDays = state.integer(
      state.read(input, 'tripDays', emptyToNull: true),
      path,
      'tripDays',
      _messages,
    );
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (name is String) {
      if (!(name.runes.length >= 1 && name.runes.length <= 80)) {
        state.fail(
          path,
          'name',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          name,
          params: const <String, Object?>{'min': 1, 'max': 80},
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
    if (kind is String) {
      if (!(const <String>{'monthly', 'trip'}.contains(kind))) {
        state.fail(
          path,
          'kind',
          IssueCodes.inList,
          DefaultMessages.inList,
          kind,
          params: const <String, Object?>{'values': 'monthly, and trip'},
          messages: _messages,
        );
      }
    }
    if (tripStart is String) {
      if (!(const DateFormatted('Y-m-d')
          .check(tripStart, state.context(path, 'tripStart', tripStart)))) {
        state.failRule(
          const DateFormatted('Y-m-d'),
          path,
          'tripStart',
          tripStart,
          _messages,
        );
      }
    }
    if (tripDays is int) {
      if (!(tripDays >= 1)) {
        state.fail(
          path,
          'tripDays',
          IssueCodes.min,
          DefaultMessages.min,
          tripDays,
          params: const <String, Object?>{'min': 1},
          messages: _messages,
        );
      } else if (!(tripDays <= 366)) {
        state.fail(
          path,
          'tripDays',
          IssueCodes.max,
          DefaultMessages.max,
          tripDays,
          params: const <String, Object?>{'max': 366},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return CreateGroup(
      name: name as String,
      currency: currency is Undefined ? null : currency as String?,
      kind: kind is Undefined ? null : kind as String?,
      tripStart: tripStart is Undefined ? null : tripStart as String?,
      tripDays: tripDays is Undefined ? null : tripDays as int?,
    );
  }

  @override
  CreateGroup fromMap(Map<String, dynamic> map) {
    return CreateGroup(
      name: map['name'] as String,
      currency: map['currency'] == null ? null : (map['currency'] as String),
      kind: map['kind'] == null ? null : (map['kind'] as String),
      tripStart: map['tripStart'] == null ? null : (map['tripStart'] as String),
      tripDays: map['tripDays'] == null
          ? null
          : ((map['tripDays'] as num).toInt()),
    );
  }

  @override
  Map<String, dynamic> toMap(CreateGroup dto) {
    return <String, dynamic>{
      'name': dto.name,
      'currency': dto.currency,
      'kind': dto.kind,
      'tripStart': dto.tripStart,
      'tripDays': dto.tripDays,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeCreateGroup(object as CreateGroup, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'CreateGroup',
      'properties': <String, dynamic>{
        'name': <String, dynamic>{
          'type': 'string',
          'minLength': 1,
          'maxLength': 80,
          'description': 'Group name, e.g. "Family".',
        },
        'currency': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'pattern': '^(?:[A-Z]{3})\$',
          'description':
              '3-letter currency code, e.g. "THB" or "USD". Defaults to THB.',
        },
        'kind': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'enum': <dynamic>['monthly', 'trip'],
          'description': '"monthly" (budget and totals per month) or "trip" (one budget, no months: every expense counts, for a one-time event).',
        },
        'tripStart': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'description':
              'Trip only: the first day, YYYY-MM-DD. Defaults to today.',
        },
        'tripDays': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'minimum': 1,
          'maximum': 366,
          'description': 'Trip only: how many days the trip lasts.',
        },
      },
      'required': <dynamic>['name'],
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'tripStart',
    ], const DateFormatted('Y-m-d').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [CreateGroup], as `toMap()` gives it.
void $writeCreateGroup(CreateGroup dto, JsonWriter writer) {
  writer.run(_$CreateGroupDto._nameKey);
  writer.string(dto.name);
  writer.run(_$CreateGroupDto._currencyKey);
  writer.string(dto.currency);
  writer.run(_$CreateGroupDto._kindKey);
  writer.string(dto.kind);
  writer.run(_$CreateGroupDto._tripStartKey);
  writer.string(dto.tripStart);
  writer.run(_$CreateGroupDto._tripDaysKey);
  writer.integer(dto.tripDays);
  writer.run(_$CreateGroupDto._end);
}

/// The checks, the converter and the JSON Schema of [UpdateGroup].
const DtoSchema<UpdateGroup> $UpdateGroupDto = _$UpdateGroupDto();

class _$UpdateGroupDto extends DtoSchema<UpdateGroup>
    implements JsonObjectWriter {
  const _$UpdateGroupDto();

  static const Map<String, String> _messages = <String, String>{};

  static final RegExp _r0 = RegExp('^(?:[A-Z]{3})\$');
  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _nameKey = JsonRun(',"name":');
  static final JsonRun _currencyKey = JsonRun(',"currency":');
  static final JsonRun _splitEnabledKey = JsonRun(',"splitEnabled":');
  static final JsonRun _kindKey = JsonRun(',"kind":');
  static final JsonRun _tripStartKey = JsonRun(',"tripStart":');
  static final JsonRun _tripDaysKey = JsonRun(',"tripDays":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => UpdateGroup;

  @override
  String get name => 'UpdateGroup';

  @override
  bool get usesRequiredWhen => false;

  @override
  UpdateGroup? convert(Object? input, DtoState state, List<Object> path) {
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
    // splitEnabled: bool?
    Object? splitEnabled = state.boolean(
      state.read(input, 'splitEnabled', emptyToNull: true),
      path,
      'splitEnabled',
      _messages,
    );
    // kind: String?
    Object? kind = state.string(
      state.read(input, 'kind', emptyToNull: true),
      path,
      'kind',
      _messages,
    );
    // tripStart: String?
    Object? tripStart = state.string(
      state.read(input, 'tripStart', emptyToNull: true),
      path,
      'tripStart',
      _messages,
    );
    // tripDays: int?
    Object? tripDays = state.integer(
      state.read(input, 'tripDays', emptyToNull: true),
      path,
      'tripDays',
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
    if (name is String) {
      if (!(name.runes.length >= 1 && name.runes.length <= 80)) {
        state.fail(
          path,
          'name',
          IssueCodes.lengthBetween,
          DefaultMessages.lengthBetween,
          name,
          params: const <String, Object?>{'min': 1, 'max': 80},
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
    if (kind is String) {
      if (!(const <String>{'monthly', 'trip'}.contains(kind))) {
        state.fail(
          path,
          'kind',
          IssueCodes.inList,
          DefaultMessages.inList,
          kind,
          params: const <String, Object?>{'values': 'monthly, and trip'},
          messages: _messages,
        );
      }
    }
    if (tripStart is String) {
      if (!(const DateFormatted('Y-m-d')
          .check(tripStart, state.context(path, 'tripStart', tripStart)))) {
        state.failRule(
          const DateFormatted('Y-m-d'),
          path,
          'tripStart',
          tripStart,
          _messages,
        );
      }
    }
    if (tripDays is int) {
      if (!(tripDays >= 1)) {
        state.fail(
          path,
          'tripDays',
          IssueCodes.min,
          DefaultMessages.min,
          tripDays,
          params: const <String, Object?>{'min': 1},
          messages: _messages,
        );
      } else if (!(tripDays <= 366)) {
        state.fail(
          path,
          'tripDays',
          IssueCodes.max,
          DefaultMessages.max,
          tripDays,
          params: const <String, Object?>{'max': 366},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return UpdateGroup(
      groupId: groupId is Undefined ? null : groupId as int?,
      name: name is Undefined ? null : name as String?,
      currency: currency is Undefined ? null : currency as String?,
      splitEnabled: splitEnabled is Undefined ? null : splitEnabled as bool?,
      kind: kind is Undefined ? null : kind as String?,
      tripStart: tripStart is Undefined ? null : tripStart as String?,
      tripDays: tripDays is Undefined ? null : tripDays as int?,
    );
  }

  @override
  UpdateGroup fromMap(Map<String, dynamic> map) {
    return UpdateGroup(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      name: map['name'] == null ? null : (map['name'] as String),
      currency: map['currency'] == null ? null : (map['currency'] as String),
      splitEnabled: map['splitEnabled'] == null
          ? null
          : (map['splitEnabled'] as bool),
      kind: map['kind'] == null ? null : (map['kind'] as String),
      tripStart: map['tripStart'] == null ? null : (map['tripStart'] as String),
      tripDays: map['tripDays'] == null
          ? null
          : ((map['tripDays'] as num).toInt()),
    );
  }

  @override
  Map<String, dynamic> toMap(UpdateGroup dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      'name': dto.name,
      'currency': dto.currency,
      'splitEnabled': dto.splitEnabled,
      'kind': dto.kind,
      'tripStart': dto.tripStart,
      'tripDays': dto.tripDays,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeUpdateGroup(object as UpdateGroup, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'UpdateGroup',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'name': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'minLength': 1,
          'maxLength': 80,
          'description': 'New group name.',
        },
        'currency': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'pattern': '^(?:[A-Z]{3})\$',
          'description':
              'New currency. 3-letter currency code, e.g. "THB" or "USD".',
        },
        'splitEnabled': <String, dynamic>{
          'type': <dynamic>['boolean', 'null'],
          'description': 'Turn on to split costs: each expense has a payer, and the members settle up each month.',
        },
        'kind': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'enum': <dynamic>['monthly', 'trip'],
          'description': '"monthly" (budget and totals per month) or "trip" (one budget, no months: every expense counts, for a one-time event).',
        },
        'tripStart': <String, dynamic>{
          'type': <dynamic>['string', 'null'],
          'description':
              'Trip only: the first day, YYYY-MM-DD. Defaults to today.',
        },
        'tripDays': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'minimum': 1,
          'maximum': 366,
          'description': 'Trip only: how many days the trip lasts.',
        },
      },
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'tripStart',
    ], const DateFormatted('Y-m-d').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [UpdateGroup], as `toMap()` gives it.
void $writeUpdateGroup(UpdateGroup dto, JsonWriter writer) {
  writer.run(_$UpdateGroupDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$UpdateGroupDto._nameKey);
  writer.string(dto.name);
  writer.run(_$UpdateGroupDto._currencyKey);
  writer.string(dto.currency);
  writer.run(_$UpdateGroupDto._splitEnabledKey);
  writer.boolean(dto.splitEnabled);
  writer.run(_$UpdateGroupDto._kindKey);
  writer.string(dto.kind);
  writer.run(_$UpdateGroupDto._tripStartKey);
  writer.string(dto.tripStart);
  writer.run(_$UpdateGroupDto._tripDaysKey);
  writer.integer(dto.tripDays);
  writer.run(_$UpdateGroupDto._end);
}

/// The checks, the converter and the JSON Schema of [SetBudget].
const DtoSchema<SetBudget> $SetBudgetDto = _$SetBudgetDto();

class _$SetBudgetDto extends DtoSchema<SetBudget> implements JsonObjectWriter {
  const _$SetBudgetDto();

  static const Map<String, String> _messages = <String, String>{};

  @override
  Type get type => SetBudget;

  @override
  String get name => 'SetBudget';

  @override
  bool get hasChecks => true;

  @override
  bool get usesRequiredWhen => false;

  @override
  SetBudget? convert(Object? input, DtoState state, List<Object> path) {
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
    // month: String
    Object? month = state.string(
      state.read(input, 'month', emptyToNull: true),
      path,
      'month',
      _messages,
      trim: true,
    );
    if (month == null || month is Undefined)
      state.required(path, 'month', _messages);
    // budget: Maybe<num?>
    Object? budget = state.number(
      state.read(input, 'budget', emptyToNull: true),
      path,
      'budget',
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
    if (budget is num) {
      if (!(budget >= 0)) {
        state.fail(
          path,
          'budget',
          IssueCodes.min,
          DefaultMessages.min,
          budget,
          params: const <String, Object?>{'min': 0},
          messages: _messages,
        );
      } else if (!(budget <= 1000000000)) {
        state.fail(
          path,
          'budget',
          IssueCodes.max,
          DefaultMessages.max,
          budget,
          params: const <String, Object?>{'max': 1000000000},
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return SetBudget(
      groupId: groupId is Undefined ? null : groupId as int?,
      month: month as String,
      budget: budget is Undefined
          ? const Maybe<num?>.missing()
          : Maybe<num?>(budget as num?),
    );
  }

  @override
  void crossCheck(SetBudget dto, DtoState state, List<Object> path) {
    dto.validate(DtoErrors(state, path));
  }

  @override
  SetBudget fromMap(Map<String, dynamic> map) {
    return SetBudget(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      month: map['month'] as String,
      budget: map.containsKey('budget')
          ? Maybe<num?>(map['budget'] == null ? null : (map['budget'] as num))
          : const Maybe<num?>.missing(),
    );
  }

  @override
  Map<String, dynamic> toMap(SetBudget dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      'month': dto.month,
      if (dto.budget case Maybe<num?>(isPresent: true, value: num? budget))
        'budget': budget,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeSetBudget(object as SetBudget, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    Map<String, dynamic> schema = <String, dynamic>{
      'type': 'object',
      'title': 'SetBudget',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'month': <String, dynamic>{
          'type': 'string',
          'description': 'Month in YYYY-MM format.',
        },
        'budget': <String, dynamic>{
          'type': <dynamic>['number', 'null'],
          'minimum': 0,
          'maximum': 1000000000,
          'description': 'Monthly budget in dollars. Pass null to clear the budget of this month, so the one before carries forward again.',
        },
      },
      'required': <dynamic>['month'],
    };
    JsonSchemaTools.merge(schema, <String>[
      'properties',
      'month',
    ], const DateFormatted('Y-m').toJsonSchema());
    return schema;
  }
}

/// Writes the JSON of [SetBudget], as `toMap()` gives it.
void $writeSetBudget(SetBudget dto, JsonWriter writer) {
  writer.startObject();
  writer.key('groupId');
  writer.integer(dto.groupId);
  writer.key('month');
  writer.string(dto.month);
  if (dto.budget case Maybe<num?>(isPresent: true, value: num? budget)) {
    writer.key('budget');
    writer.value(budget);
  }
  writer.endObject();
}

/// The checks, the converter and the JSON Schema of [Invite].
const DtoSchema<Invite> $InviteDto = _$InviteDto();

class _$InviteDto extends DtoSchema<Invite> implements JsonObjectWriter {
  const _$InviteDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _accountIdKey = JsonRun(',"accountId":');
  static final JsonRun _emailKey = JsonRun(',"email":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => Invite;

  @override
  String get name => 'Invite';

  @override
  bool get usesRequiredWhen => false;

  @override
  Invite? convert(Object? input, DtoState state, List<Object> path) {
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
    // accountId: int?
    Object? accountId = state.integer(
      state.read(input, 'accountId', emptyToNull: true),
      path,
      'accountId',
      _messages,
    );
    // email: String
    Object? email = state.string(
      state.read(input, 'email', emptyToNull: true),
      path,
      'email',
      _messages,
      trim: true,
      textCase: 1,
    );
    if (email == null || email is Undefined)
      state.required(path, 'email', _messages);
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
    if (email is String) {
      if (!(Patterns.email.hasMatch(email))) {
        state.fail(
          path,
          'email',
          IssueCodes.email,
          DefaultMessages.email,
          email,
          messages: _messages,
        );
      }
    }
    if (state.issues.length != issuesBefore) return null;
    return Invite(
      groupId: groupId is Undefined ? null : groupId as int?,
      accountId: accountId is Undefined ? null : accountId as int?,
      email: email as String,
    );
  }

  @override
  Invite fromMap(Map<String, dynamic> map) {
    return Invite(
      groupId: map['groupId'] == null
          ? null
          : ((map['groupId'] as num).toInt()),
      accountId: map['accountId'] == null
          ? null
          : ((map['accountId'] as num).toInt()),
      email: map['email'] as String,
    );
  }

  @override
  Map<String, dynamic> toMap(Invite dto) {
    return <String, dynamic>{
      'groupId': dto.groupId,
      'accountId': dto.accountId,
      'email': dto.email,
    };
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeInvite(object as Invite, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'Invite',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description': 'Group ID, for invite_group_member (see list_groups).',
        },
        'accountId': <String, dynamic>{
          'type': <dynamic>['integer', 'null'],
          'exclusiveMinimum': 0,
          'description':
              'Wallet ID, for invite_wallet_member (see list_wallets).',
        },
        'email': <String, dynamic>{
          'type': 'string',
          'format': 'email',
          'description':
              'Gmail address of the person. They join when they next sign in.',
        },
      },
      'required': <dynamic>['email'],
    };
  }
}

/// Writes the JSON of [Invite], as `toMap()` gives it.
void $writeInvite(Invite dto, JsonWriter writer) {
  writer.run(_$InviteDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$InviteDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$InviteDto._emailKey);
  writer.string(dto.email);
  writer.run(_$InviteDto._end);
}

/// The checks, the converter and the JSON Schema of [NoInput].
const DtoSchema<NoInput> $NoInputDto = _$NoInputDto();

class _$NoInputDto extends DtoSchema<NoInput> implements JsonObjectWriter {
  const _$NoInputDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _end = JsonRun('{}');

  @override
  Type get type => NoInput;

  @override
  String get name => 'NoInput';

  @override
  bool get usesRequiredWhen => false;

  @override
  NoInput? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    if (state.issues.length != issuesBefore && !state.allErrors) return null;
    if (state.issues.length != issuesBefore) return null;
    return NoInput();
  }

  @override
  NoInput fromMap(Map<String, dynamic> map) {
    return NoInput();
  }

  @override
  Map<String, dynamic> toMap(NoInput dto) {
    return <String, dynamic>{};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeNoInput(object as NoInput, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'NoInput',
      'properties': <String, dynamic>{},
    };
  }
}

/// Writes the JSON of [NoInput], as `toMap()` gives it.
void $writeNoInput(NoInput dto, JsonWriter writer) {
  writer.run(_$NoInputDto._end);
}

/// The checks, the converter and the JSON Schema of [GroupRef].
const DtoSchema<GroupRef> $GroupRefDto = _$GroupRefDto();

class _$GroupRefDto extends DtoSchema<GroupRef> implements JsonObjectWriter {
  const _$GroupRefDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => GroupRef;

  @override
  String get name => 'GroupRef';

  @override
  bool get usesRequiredWhen => false;

  @override
  GroupRef? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // groupId: int
    Object? groupId = state.integer(
      state.read(input, 'groupId'),
      path,
      'groupId',
      _messages,
    );
    if (groupId == null || groupId is Undefined)
      state.required(path, 'groupId', _messages);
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
    if (state.issues.length != issuesBefore) return null;
    return GroupRef(groupId: groupId as int);
  }

  @override
  GroupRef fromMap(Map<String, dynamic> map) {
    return GroupRef(groupId: (map['groupId'] as num).toInt());
  }

  @override
  Map<String, dynamic> toMap(GroupRef dto) {
    return <String, dynamic>{'groupId': dto.groupId};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeGroupRef(object as GroupRef, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'GroupRef',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
      },
      'required': <dynamic>['groupId'],
    };
  }
}

/// Writes the JSON of [GroupRef], as `toMap()` gives it.
void $writeGroupRef(GroupRef dto, JsonWriter writer) {
  writer.run(_$GroupRefDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$GroupRefDto._end);
}

/// The checks, the converter and the JSON Schema of [GroupItemRef].
const DtoSchema<GroupItemRef> $GroupItemRefDto = _$GroupItemRefDto();

class _$GroupItemRefDto extends DtoSchema<GroupItemRef>
    implements JsonObjectWriter {
  const _$GroupItemRefDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _idKey = JsonRun(',"id":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => GroupItemRef;

  @override
  String get name => 'GroupItemRef';

  @override
  bool get usesRequiredWhen => false;

  @override
  GroupItemRef? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // groupId: int
    Object? groupId = state.integer(
      state.read(input, 'groupId'),
      path,
      'groupId',
      _messages,
    );
    if (groupId == null || groupId is Undefined)
      state.required(path, 'groupId', _messages);
    // id: int
    Object? id = state.integer(state.read(input, 'id'), path, 'id', _messages);
    if (id == null || id is Undefined) state.required(path, 'id', _messages);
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
    if (state.issues.length != issuesBefore) return null;
    return GroupItemRef(groupId: groupId as int, id: id as int);
  }

  @override
  GroupItemRef fromMap(Map<String, dynamic> map) {
    return GroupItemRef(
      groupId: (map['groupId'] as num).toInt(),
      id: (map['id'] as num).toInt(),
    );
  }

  @override
  Map<String, dynamic> toMap(GroupItemRef dto) {
    return <String, dynamic>{'groupId': dto.groupId, 'id': dto.id};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeGroupItemRef(object as GroupItemRef, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'GroupItemRef',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'id': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'ID of the item (see the matching list tool). Needed by the MCP tools; HTTP takes it from the URL.',
        },
      },
      'required': <dynamic>['groupId', 'id'],
    };
  }
}

/// Writes the JSON of [GroupItemRef], as `toMap()` gives it.
void $writeGroupItemRef(GroupItemRef dto, JsonWriter writer) {
  writer.run(_$GroupItemRefDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$GroupItemRefDto._idKey);
  writer.integer(dto.id);
  writer.run(_$GroupItemRefDto._end);
}

/// The checks, the converter and the JSON Schema of [GroupMemberRef].
const DtoSchema<GroupMemberRef> $GroupMemberRefDto = _$GroupMemberRefDto();

class _$GroupMemberRefDto extends DtoSchema<GroupMemberRef>
    implements JsonObjectWriter {
  const _$GroupMemberRefDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonRun _groupIdKey = JsonRun('{"groupId":');
  static final JsonRun _memberIdKey = JsonRun(',"memberId":');
  static final JsonRun _end = JsonRun('}');

  @override
  Type get type => GroupMemberRef;

  @override
  String get name => 'GroupMemberRef';

  @override
  bool get usesRequiredWhen => false;

  @override
  GroupMemberRef? convert(Object? input, DtoState state, List<Object> path) {
    if (input is! Map) {
      state.notObject(input, path, _messages);
      return null;
    }
    int issuesBefore = state.issues.length;
    // groupId: int
    Object? groupId = state.integer(
      state.read(input, 'groupId'),
      path,
      'groupId',
      _messages,
    );
    if (groupId == null || groupId is Undefined)
      state.required(path, 'groupId', _messages);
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
    return GroupMemberRef(groupId: groupId as int, memberId: memberId as int);
  }

  @override
  GroupMemberRef fromMap(Map<String, dynamic> map) {
    return GroupMemberRef(
      groupId: (map['groupId'] as num).toInt(),
      memberId: (map['memberId'] as num).toInt(),
    );
  }

  @override
  Map<String, dynamic> toMap(GroupMemberRef dto) {
    return <String, dynamic>{'groupId': dto.groupId, 'memberId': dto.memberId};
  }

  @override
  void writeObject(Object object, JsonWriter writer) =>
      $writeGroupMemberRef(object as GroupMemberRef, writer);

  @override
  Map<String, dynamic> toJsonSchema() {
    return <String, dynamic>{
      'type': 'object',
      'title': 'GroupMemberRef',
      'properties': <String, dynamic>{
        'groupId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Group ID (see list_groups). Needed by the MCP tools; HTTP uses the X-Group-Id header.',
        },
        'memberId': <String, dynamic>{
          'type': 'integer',
          'exclusiveMinimum': 0,
          'description': 'Member ID (see list_group_members).',
        },
      },
      'required': <dynamic>['groupId', 'memberId'],
    };
  }
}

/// Writes the JSON of [GroupMemberRef], as `toMap()` gives it.
void $writeGroupMemberRef(GroupMemberRef dto, JsonWriter writer) {
  writer.run(_$GroupMemberRefDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$GroupMemberRefDto._memberIdKey);
  writer.integer(dto.memberId);
  writer.run(_$GroupMemberRefDto._end);
}
