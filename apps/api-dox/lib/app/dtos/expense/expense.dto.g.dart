// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'expense.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CreateExpense].
const DtoSchema<CreateExpense> $CreateExpenseDto = _$CreateExpenseDto();

class _$CreateExpenseDto extends DtoSchema<CreateExpense>
    implements JsonObjectWriter, JsonObjectReader {
  const _$CreateExpenseDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'groupId',
    'categoryId',
    'amount',
    'occurredOn',
    'note',
    'accountId',
  ]);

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
  CreateExpense? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
    Object? categoryId = undefined;
    num? amount;
    String? occurredOn;
    Object? note = undefined;
    Object? accountId = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 3) == 0x203a22644970756f) {
          $p += 11;
        } else if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 2) == 0x3a22644970756f72) {
          $p += 10;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              groupId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              groupId = _read0($reader, state);
              $p = $reader.here;
            }
          }
          $last = 1;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x6f6765746163222c &&
            $reader.wordAt($p + 6) == 0x3a22644979726f67) {
          $p += 14;
        } else if ($reader.wordAt($p) == 0x676574616322202c &&
            $reader.wordAt($p + 8) == 0x203a22644979726f) {
          $p += 16;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              categoryId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              categoryId = _read1($reader, state);
              $p = $reader.here;
            }
          }
          $last = 2;
        }
      }
      if ($reader.wordAt($p) == 0x746e756f6d61222c &&
          $reader.wordAt($p + 2) == 0x3a22746e756f6d61) {
        $p += 10;
      } else if ($reader.wordAt($p) == 0x6e756f6d6122202c &&
          $reader.wordAt($p + 4) == 0x203a22746e756f6d) {
        $p += 12;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      amount = _read2($reader, state);
      $p = $reader.here;
      $last = 3;
      if ($reader.wordAt($p) == 0x72727563636f222c &&
          $reader.wordAt($p + 6) == 0x3a226e4f64657272) {
        $p += 14;
      } else if ($reader.wordAt($p) == 0x727563636f22202c &&
          $reader.wordAt($p + 8) == 0x203a226e4f646572) {
        $p += 16;
      } else {
        break inOrder;
      }
      if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
        occurredOn = $reader.textAt($p + 1);
        $p = $reader.to;
      } else {
        $reader.here = $p;
        occurredOn = _read3($reader, state);
        $p = $reader.here;
      }
      $last = 4;
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x3a2265746f6e222c) {
          $p += 8;
        } else if ($reader.wordAt($p) == 0x2265746f6e22202c &&
            $reader.wordAt($p + 2) == 0x203a2265746f6e22) {
          $p += 10;
        }
        if ($p != $key) {
          $reader.here = $p;
          note = _read4($reader, state);
          $p = $reader.here;
          $last = 5;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x6e756f636361222c &&
            $reader.wordAt($p + 5) == 0x3a226449746e756f) {
          $p += 13;
        } else if ($reader.wordAt($p) == 0x756f63636122202c &&
            $reader.wordAt($p + 7) == 0x203a226449746e75) {
          $p += 15;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              accountId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              accountId = _read5($reader, state);
              $p = $reader.here;
            }
          }
          $last = 6;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make(
        $reader,
        state,
        groupId,
        categoryId,
        amount,
        occurredOn,
        note,
        accountId,
      );
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      groupId,
      categoryId,
      amount,
      occurredOn,
      note,
      accountId,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static CreateExpense? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    Object? categoryId,
    num? amount,
    String? occurredOn,
    Object? note,
    Object? accountId,
  ) {
    _$CreateExpenseDraft $o = _$CreateExpenseDraft()
      ..groupId = groupId
      ..categoryId = categoryId
      ..amount = amount
      ..occurredOn = occurredOn
      ..note = note
      ..accountId = accountId;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x644970756f726722 &&
              $reader.wordAt($p + 2) == 0x3a22644970756f72) {
            int $at = $reader.spaceAt($p + 10);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.groupId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.groupId = _read0($reader, state);
                $p = $reader.here;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x726f676574616322 &&
              $reader.wordAt($p + 5) == 0x3a22644979726f67) {
            int $at = $reader.spaceAt($p + 13);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.categoryId = $value;
                $p = $reader.to;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.categoryId = _read1($reader, state);
                $p = $reader.here;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 2:
          if ($reader.wordAt($p) == 0x22746e756f6d6122 &&
              $reader.wordAt($p + 1) == 0x3a22746e756f6d61) {
            int $at = $reader.spaceAt($p + 9);
            $reader.here = $at;
            $o.amount = _read2($reader, state);
            $p = $reader.here;
            $last = 3;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 3:
          if ($reader.wordAt($p) == 0x6572727563636f22 &&
              $reader.wordAt($p + 5) == 0x3a226e4f64657272) {
            int $at = $reader.spaceAt($p + 13);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.occurredOn = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 4;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 4:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a2265746f6e22) {
            int $at = $reader.spaceAt($p + 7);
            $reader.here = $at;
            $o.note = _read4($reader, state);
            $p = $reader.here;
            $last = 5;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 5:
          if ($reader.wordAt($p) == 0x746e756f63636122 &&
              $reader.wordAt($p + 4) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.accountId = $value;
                $p = $reader.to;
                $last = 6;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.accountId = _read5($reader, state);
                $p = $reader.here;
                $last = 6;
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
          $o.groupId = _read0($reader, state);
        case 1:
          $o.categoryId = _read1($reader, state);
        case 2:
          $o.amount = _read2($reader, state);
        case 3:
          $o.occurredOn = _read3($reader, state);
        case 4:
          $o.note = _read4($reader, state);
        case 5:
          $o.accountId = _read5($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.groupId,
      $o.categoryId,
      $o.amount,
      $o.occurredOn,
      $o.note,
      $o.accountId,
    );
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);

    return groupId;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? categoryId;
    categoryId = state.integer(
      $reader.integer(),
      path,
      'categoryId',
      _messages,
    );

    return categoryId;
  }

  static num _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? amount;
    amount = state.number($reader.number(), path, 'amount', _messages);
    if (amount == null || amount is Undefined) $reader.giveUp();

    return amount as num;
  }

  static String _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? occurredOn;
    occurredOn = state.string($reader.filled(), path, 'occurredOn', _messages);
    if (occurredOn == null || occurredOn is Undefined) $reader.giveUp();

    return occurredOn as String;
  }

  static Object? _read4(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? note;
    note = state.string($reader.filled(), path, 'note', _messages, trim: true);

    return note;
  }

  static Object? _read5(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? accountId;
    accountId = state.integer($reader.integer(), path, 'accountId', _messages);

    return accountId;
  }

  @pragma('vm:prefer-inline')
  static CreateExpense? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? categoryId,
    Object? amount,
    Object? occurredOn,
    Object? note,
    Object? accountId,
  ) {
    const List<Object> path = <Object>[];
    if (amount == null) $reader.giveUp();
    if (occurredOn == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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

/// The values of a [CreateExpense] while its JSON is read.
final class _$CreateExpenseDraft {
  Object? groupId = undefined;
  Object? categoryId = undefined;
  num? amount;
  String? occurredOn;
  Object? note = undefined;
  Object? accountId = undefined;
}

/// The checks, the converter and the JSON Schema of [UpdateExpense].
const DtoSchema<UpdateExpense> $UpdateExpenseDto = _$UpdateExpenseDto();

class _$UpdateExpenseDto extends DtoSchema<UpdateExpense>
    implements JsonObjectWriter, JsonObjectReader {
  const _$UpdateExpenseDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'groupId',
    'id',
    'categoryId',
    'amount',
    'occurredOn',
    'note',
    'accountId',
  ]);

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
  UpdateExpense? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
    Object? id = undefined;
    Object? categoryId = undefined;
    Object? amount = undefined;
    Object? occurredOn = undefined;
    Object? note = undefined;
    Object? accountId = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 3) == 0x203a22644970756f) {
          $p += 11;
        } else if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 2) == 0x3a22644970756f72) {
          $p += 10;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              groupId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              groupId = _read0($reader, state);
              $p = $reader.here;
            }
          }
          $last = 1;
        }
      }
      {
        int $key = $p;
        if (($reader.wordAt($p) & 0xffffffffffff) == 0x3a226469222c) {
          $p += 6;
        } else if ($reader.wordAt($p) == 0x203a22646922202c) {
          $p += 8;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              id = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              id = _read1($reader, state);
              $p = $reader.here;
            }
          }
          $last = 2;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x6f6765746163222c &&
            $reader.wordAt($p + 6) == 0x3a22644979726f67) {
          $p += 14;
        } else if ($reader.wordAt($p) == 0x676574616322202c &&
            $reader.wordAt($p + 8) == 0x203a22644979726f) {
          $p += 16;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              categoryId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              categoryId = _read2($reader, state);
              $p = $reader.here;
            }
          }
          $last = 3;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x746e756f6d61222c &&
            $reader.wordAt($p + 2) == 0x3a22746e756f6d61) {
          $p += 10;
        } else if ($reader.wordAt($p) == 0x6e756f6d6122202c &&
            $reader.wordAt($p + 4) == 0x203a22746e756f6d) {
          $p += 12;
        }
        if ($p != $key) {
          $reader.here = $p;
          amount = _read3($reader, state);
          $p = $reader.here;
          $last = 4;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x72727563636f222c &&
            $reader.wordAt($p + 6) == 0x3a226e4f64657272) {
          $p += 14;
        } else if ($reader.wordAt($p) == 0x727563636f22202c &&
            $reader.wordAt($p + 8) == 0x203a226e4f646572) {
          $p += 16;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            occurredOn = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            occurredOn = _read4($reader, state);
            $p = $reader.here;
          }
          $last = 5;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x3a2265746f6e222c) {
          $p += 8;
        } else if ($reader.wordAt($p) == 0x2265746f6e22202c &&
            $reader.wordAt($p + 2) == 0x203a2265746f6e22) {
          $p += 10;
        }
        if ($p != $key) {
          $reader.here = $p;
          note = _read5($reader, state);
          $p = $reader.here;
          $last = 6;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x6e756f636361222c &&
            $reader.wordAt($p + 5) == 0x3a226449746e756f) {
          $p += 13;
        } else if ($reader.wordAt($p) == 0x756f63636122202c &&
            $reader.wordAt($p + 7) == 0x203a226449746e75) {
          $p += 15;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              accountId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              accountId = _read6($reader, state);
              $p = $reader.here;
            }
          }
          $last = 7;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make(
        $reader,
        state,
        groupId,
        id,
        categoryId,
        amount,
        occurredOn,
        note,
        accountId,
      );
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      groupId,
      id,
      categoryId,
      amount,
      occurredOn,
      note,
      accountId,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static UpdateExpense? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    Object? id,
    Object? categoryId,
    Object? amount,
    Object? occurredOn,
    Object? note,
    Object? accountId,
  ) {
    _$UpdateExpenseDraft $o = _$UpdateExpenseDraft()
      ..groupId = groupId
      ..id = id
      ..categoryId = categoryId
      ..amount = amount
      ..occurredOn = occurredOn
      ..note = note
      ..accountId = accountId;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x644970756f726722 &&
              $reader.wordAt($p + 2) == 0x3a22644970756f72) {
            int $at = $reader.spaceAt($p + 10);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.groupId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.groupId = _read0($reader, state);
                $p = $reader.here;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if (($reader.wordAt($p) & 0xffffffffff) == 0x3a22646922) {
            int $at = $reader.spaceAt($p + 5);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.id = $value;
                $p = $reader.to;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.id = _read1($reader, state);
                $p = $reader.here;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 2:
          if ($reader.wordAt($p) == 0x726f676574616322 &&
              $reader.wordAt($p + 5) == 0x3a22644979726f67) {
            int $at = $reader.spaceAt($p + 13);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.categoryId = $value;
                $p = $reader.to;
                $last = 3;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.categoryId = _read2($reader, state);
                $p = $reader.here;
                $last = 3;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 3:
          if ($reader.wordAt($p) == 0x22746e756f6d6122 &&
              $reader.wordAt($p + 1) == 0x3a22746e756f6d61) {
            int $at = $reader.spaceAt($p + 9);
            $reader.here = $at;
            $o.amount = _read3($reader, state);
            $p = $reader.here;
            $last = 4;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 4:
          if ($reader.wordAt($p) == 0x6572727563636f22 &&
              $reader.wordAt($p + 5) == 0x3a226e4f64657272) {
            int $at = $reader.spaceAt($p + 13);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.occurredOn = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 5;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.occurredOn = _read4($reader, state);
              $p = $reader.here;
              $last = 5;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 5:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a2265746f6e22) {
            int $at = $reader.spaceAt($p + 7);
            $reader.here = $at;
            $o.note = _read5($reader, state);
            $p = $reader.here;
            $last = 6;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 6:
          if ($reader.wordAt($p) == 0x746e756f63636122 &&
              $reader.wordAt($p + 4) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.accountId = $value;
                $p = $reader.to;
                $last = 7;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.accountId = _read6($reader, state);
                $p = $reader.here;
                $last = 7;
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
          $o.groupId = _read0($reader, state);
        case 1:
          $o.id = _read1($reader, state);
        case 2:
          $o.categoryId = _read2($reader, state);
        case 3:
          $o.amount = _read3($reader, state);
        case 4:
          $o.occurredOn = _read4($reader, state);
        case 5:
          $o.note = _read5($reader, state);
        case 6:
          $o.accountId = _read6($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.groupId,
      $o.id,
      $o.categoryId,
      $o.amount,
      $o.occurredOn,
      $o.note,
      $o.accountId,
    );
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);

    return groupId;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? id;
    id = state.integer($reader.integer(), path, 'id', _messages);

    return id;
  }

  static Object? _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? categoryId;
    categoryId = state.integer(
      $reader.integer(),
      path,
      'categoryId',
      _messages,
    );

    return categoryId;
  }

  static Object? _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? amount;
    amount = state.number($reader.number(), path, 'amount', _messages);

    return amount;
  }

  static Object? _read4(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? occurredOn;
    occurredOn = state.string($reader.filled(), path, 'occurredOn', _messages);

    return occurredOn;
  }

  static Object? _read5(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? note;
    note = state.string($reader.filled(), path, 'note', _messages, trim: true);

    return note;
  }

  static Object? _read6(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? accountId;
    accountId = state.integer($reader.integer(), path, 'accountId', _messages);

    return accountId;
  }

  @pragma('vm:prefer-inline')
  static UpdateExpense? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? id,
    Object? categoryId,
    Object? amount,
    Object? occurredOn,
    Object? note,
    Object? accountId,
  ) {
    const List<Object> path = <Object>[];
    $reader.end();
    int issuesBefore = state.issues.length;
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

/// The values of a [UpdateExpense] while its JSON is read.
final class _$UpdateExpenseDraft {
  Object? groupId = undefined;
  Object? id = undefined;
  Object? categoryId = undefined;
  Object? amount = undefined;
  Object? occurredOn = undefined;
  Object? note = undefined;
  Object? accountId = undefined;
}

/// The checks, the converter and the JSON Schema of [MonthQuery].
const DtoSchema<MonthQuery> $MonthQueryDto = _$MonthQueryDto();

class _$MonthQueryDto extends DtoSchema<MonthQuery>
    implements JsonObjectWriter, JsonObjectReader {
  const _$MonthQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'groupId',
    'month',
  ]);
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
  MonthQuery? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
    Object? month = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 3) == 0x203a22644970756f) {
          $p += 11;
        } else if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 2) == 0x3a22644970756f72) {
          $p += 10;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              groupId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              groupId = _read0($reader, state);
              $p = $reader.here;
            }
          }
          $last = 1;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x2268746e6f6d222c &&
            $reader.wordAt($p + 1) == 0x3a2268746e6f6d22) {
          $p += 9;
        } else if ($reader.wordAt($p) == 0x68746e6f6d22202c &&
            $reader.wordAt($p + 3) == 0x203a2268746e6f6d) {
          $p += 11;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            month = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            month = _read1($reader, state);
            $p = $reader.here;
          }
          $last = 2;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, groupId, month);
    }
    return _readRest($reader, state, $last, $p, groupId, month);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static MonthQuery? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    Object? month,
  ) {
    _$MonthQueryDraft $o = _$MonthQueryDraft()
      ..groupId = groupId
      ..month = month;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x644970756f726722 &&
              $reader.wordAt($p + 2) == 0x3a22644970756f72) {
            int $at = $reader.spaceAt($p + 10);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.groupId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.groupId = _read0($reader, state);
                $p = $reader.here;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x3a2268746e6f6d22) {
            int $at = $reader.spaceAt($p + 8);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.month = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 2;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.month = _read1($reader, state);
              $p = $reader.here;
              $last = 2;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.groupId = _read0($reader, state);
        case 1:
          $o.month = _read1($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.groupId, $o.month);
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);

    return groupId;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? month;
    month = state.string($reader.string(), path, 'month', _messages);

    return month;
  }

  @pragma('vm:prefer-inline')
  static MonthQuery? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? month,
  ) {
    const List<Object> path = <Object>[];
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x4970756f7267227b);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    writer.end(at);
    writer.integer(dto.groupId);
    at = writer.begin();
    writer.word(at, 0x2268746e6f6d222c);
    writer.word(at + 8, 0x3a);
    at += 9;
    writer.end(at);
    writer.string(dto.month);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$MonthQueryDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$MonthQueryDto._monthKey);
  writer.string(dto.month);
  writer.run(_$MonthQueryDto._end);
}

/// The values of a [MonthQuery] while its JSON is read.
final class _$MonthQueryDraft {
  Object? groupId = undefined;
  Object? month = undefined;
}

/// The checks, the converter and the JSON Schema of [SearchQuery].
const DtoSchema<SearchQuery> $SearchQueryDto = _$SearchQueryDto();

class _$SearchQueryDto extends DtoSchema<SearchQuery>
    implements JsonObjectWriter, JsonObjectReader {
  const _$SearchQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'groupId',
    'q',
    'categoryId',
    'from',
    'to',
  ]);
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
  SearchQuery? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
    Object? qValue = undefined;
    Object? categoryId = undefined;
    Object? from = undefined;
    Object? to = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 3) == 0x203a22644970756f) {
          $p += 11;
        } else if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 2) == 0x3a22644970756f72) {
          $p += 10;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              groupId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              groupId = _read0($reader, state);
              $p = $reader.here;
            }
          }
          $last = 1;
        }
      }
      {
        int $key = $p;
        if (($reader.wordAt($p) & 0xffffffffff) == 0x3a2271222c) {
          $p += 5;
        } else if (($reader.wordAt($p) & 0xffffffffffffff) ==
            0x203a227122202c) {
          $p += 7;
        }
        if ($p != $key) {
          $reader.here = $p;
          qValue = _read1($reader, state);
          $p = $reader.here;
          $last = 2;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x6f6765746163222c &&
            $reader.wordAt($p + 6) == 0x3a22644979726f67) {
          $p += 14;
        } else if ($reader.wordAt($p) == 0x676574616322202c &&
            $reader.wordAt($p + 8) == 0x203a22644979726f) {
          $p += 16;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              categoryId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              categoryId = _read2($reader, state);
              $p = $reader.here;
            }
          }
          $last = 3;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x3a226d6f7266222c) {
          $p += 8;
        } else if ($reader.wordAt($p) == 0x226d6f726622202c &&
            $reader.wordAt($p + 2) == 0x203a226d6f726622) {
          $p += 10;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            from = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            from = _read3($reader, state);
            $p = $reader.here;
          }
          $last = 4;
        }
      }
      {
        int $key = $p;
        if (($reader.wordAt($p) & 0xffffffffffff) == 0x3a226f74222c) {
          $p += 6;
        } else if ($reader.wordAt($p) == 0x203a226f7422202c) {
          $p += 8;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            to = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            to = _read4($reader, state);
            $p = $reader.here;
          }
          $last = 5;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, groupId, qValue, categoryId, from, to);
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      groupId,
      qValue,
      categoryId,
      from,
      to,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static SearchQuery? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    Object? qValue,
    Object? categoryId,
    Object? from,
    Object? to,
  ) {
    _$SearchQueryDraft $o = _$SearchQueryDraft()
      ..groupId = groupId
      ..qValue = qValue
      ..categoryId = categoryId
      ..from = from
      ..to = to;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x644970756f726722 &&
              $reader.wordAt($p + 2) == 0x3a22644970756f72) {
            int $at = $reader.spaceAt($p + 10);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.groupId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.groupId = _read0($reader, state);
                $p = $reader.here;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if (($reader.wordAt($p) & 0xffffffff) == 0x3a227122) {
            int $at = $reader.spaceAt($p + 4);
            $reader.here = $at;
            $o.qValue = _read1($reader, state);
            $p = $reader.here;
            $last = 2;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 2:
          if ($reader.wordAt($p) == 0x726f676574616322 &&
              $reader.wordAt($p + 5) == 0x3a22644979726f67) {
            int $at = $reader.spaceAt($p + 13);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.categoryId = $value;
                $p = $reader.to;
                $last = 3;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.categoryId = _read2($reader, state);
                $p = $reader.here;
                $last = 3;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 3:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a226d6f726622) {
            int $at = $reader.spaceAt($p + 7);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.from = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 4;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.from = _read3($reader, state);
              $p = $reader.here;
              $last = 4;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 4:
          if (($reader.wordAt($p) & 0xffffffffff) == 0x3a226f7422) {
            int $at = $reader.spaceAt($p + 5);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.to = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 5;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            } else {
              $reader.here = $at;
              $o.to = _read4($reader, state);
              $p = $reader.here;
              $last = 5;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.groupId = _read0($reader, state);
        case 1:
          $o.qValue = _read1($reader, state);
        case 2:
          $o.categoryId = _read2($reader, state);
        case 3:
          $o.from = _read3($reader, state);
        case 4:
          $o.to = _read4($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.groupId,
      $o.qValue,
      $o.categoryId,
      $o.from,
      $o.to,
    );
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);

    return groupId;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? qValue;
    qValue = state.string($reader.filled(), path, 'q', _messages, trim: true);

    return qValue;
  }

  static Object? _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? categoryId;
    categoryId = state.integer(
      $reader.integer(),
      path,
      'categoryId',
      _messages,
    );

    return categoryId;
  }

  static Object? _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? from;
    from = state.string($reader.filled(), path, 'from', _messages);

    return from;
  }

  static Object? _read4(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? to;
    to = state.string($reader.filled(), path, 'to', _messages);

    return to;
  }

  @pragma('vm:prefer-inline')
  static SearchQuery? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? qValue,
    Object? categoryId,
    Object? from,
    Object? to,
  ) {
    const List<Object> path = <Object>[];
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x4970756f7267227b);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    writer.end(at);
    writer.integer(dto.groupId);
    at = writer.begin();
    writer.word(at, 0x3a2271222c);
    at += 5;
    writer.end(at);
    writer.string(dto.q);
    at = writer.begin();
    writer.word(at, 0x6f6765746163222c);
    writer.word(at + 8, 0x3a2264497972);
    at += 14;
    writer.end(at);
    writer.integer(dto.categoryId);
    at = writer.begin();
    writer.word(at, 0x3a226d6f7266222c);
    at += 8;
    writer.end(at);
    writer.string(dto.from);
    at = writer.begin();
    writer.word(at, 0x3a226f74222c);
    at += 6;
    writer.end(at);
    writer.string(dto.to);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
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

/// The values of a [SearchQuery] while its JSON is read.
final class _$SearchQueryDraft {
  Object? groupId = undefined;
  Object? qValue = undefined;
  Object? categoryId = undefined;
  Object? from = undefined;
  Object? to = undefined;
}

/// The checks, the converter and the JSON Schema of [YearQuery].
const DtoSchema<YearQuery> $YearQueryDto = _$YearQueryDto();

class _$YearQueryDto extends DtoSchema<YearQuery>
    implements JsonObjectWriter, JsonObjectReader {
  const _$YearQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['groupId', 'year']);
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
  YearQuery? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
    Object? year = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 3) == 0x203a22644970756f) {
          $p += 11;
        } else if ($reader.wordAt($p) == 0x644970756f726722 &&
            $reader.wordAt($p + 2) == 0x3a22644970756f72) {
          $p += 10;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              groupId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              groupId = _read0($reader, state);
              $p = $reader.here;
            }
          }
          $last = 1;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x3a2272616579222c) {
          $p += 8;
        } else if ($reader.wordAt($p) == 0x227261657922202c &&
            $reader.wordAt($p + 2) == 0x203a227261657922) {
          $p += 10;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              year = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              year = _read1($reader, state);
              $p = $reader.here;
            }
          }
          $last = 2;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, groupId, year);
    }
    return _readRest($reader, state, $last, $p, groupId, year);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static YearQuery? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    Object? year,
  ) {
    _$YearQueryDraft $o = _$YearQueryDraft()
      ..groupId = groupId
      ..year = year;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x644970756f726722 &&
              $reader.wordAt($p + 2) == 0x3a22644970756f72) {
            int $at = $reader.spaceAt($p + 10);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.groupId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.groupId = _read0($reader, state);
                $p = $reader.here;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a227261657922) {
            int $at = $reader.spaceAt($p + 7);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.year = $value;
                $p = $reader.to;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.year = _read1($reader, state);
                $p = $reader.here;
                $last = 2;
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
          $o.groupId = _read0($reader, state);
        case 1:
          $o.year = _read1($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.groupId, $o.year);
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);

    return groupId;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? year;
    year = state.integer($reader.integer(), path, 'year', _messages);

    return year;
  }

  @pragma('vm:prefer-inline')
  static YearQuery? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? year,
  ) {
    const List<Object> path = <Object>[];
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x4970756f7267227b);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    writer.end(at);
    writer.integer(dto.groupId);
    at = writer.begin();
    writer.word(at, 0x3a2272616579222c);
    at += 8;
    writer.end(at);
    writer.integer(dto.year);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$YearQueryDto._groupIdKey);
  writer.integer(dto.groupId);
  writer.run(_$YearQueryDto._yearKey);
  writer.integer(dto.year);
  writer.run(_$YearQueryDto._end);
}

/// The values of a [YearQuery] while its JSON is read.
final class _$YearQueryDraft {
  Object? groupId = undefined;
  Object? year = undefined;
}
