// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'recurring.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CreateRecurring].
const DtoSchema<CreateRecurring> $CreateRecurringDto = _$CreateRecurringDto();

class _$CreateRecurringDto extends DtoSchema<CreateRecurring>
    implements JsonObjectWriter, JsonObjectReader {
  const _$CreateRecurringDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'groupId',
    'categoryId',
    'amount',
    'dayOfMonth',
    'note',
    'accountId',
  ]);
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
  CreateRecurring? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
    int? categoryId;
    num? amount;
    int? dayOfMonth;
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
      if ($reader.wordAt($p) == 0x6f6765746163222c &&
          $reader.wordAt($p + 6) == 0x3a22644979726f67) {
        $p += 14;
      } else if ($reader.wordAt($p) == 0x676574616322202c &&
          $reader.wordAt($p + 8) == 0x203a22644979726f) {
        $p += 16;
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
          categoryId = _read1($reader, state);
          $p = $reader.here;
        }
      }
      $last = 2;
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
      if ($reader.wordAt($p) == 0x4d664f796164222c &&
          $reader.wordAt($p + 6) == 0x3a2268746e6f4d66) {
        $p += 14;
      } else if ($reader.wordAt($p) == 0x664f79616422202c &&
          $reader.wordAt($p + 8) == 0x203a2268746e6f4d) {
        $p += 16;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          dayOfMonth = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          dayOfMonth = _read3($reader, state);
          $p = $reader.here;
        }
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
        dayOfMonth,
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
      dayOfMonth,
      note,
      accountId,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static CreateRecurring? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    int? categoryId,
    num? amount,
    int? dayOfMonth,
    Object? note,
    Object? accountId,
  ) {
    _$CreateRecurringDraft $o = _$CreateRecurringDraft()
      ..groupId = groupId
      ..categoryId = categoryId
      ..amount = amount
      ..dayOfMonth = dayOfMonth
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
          if ($reader.wordAt($p) == 0x6f4d664f79616422 &&
              $reader.wordAt($p + 5) == 0x3a2268746e6f4d66) {
            int $at = $reader.spaceAt($p + 13);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.dayOfMonth = $value;
                $p = $reader.to;
                $last = 4;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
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
          $o.dayOfMonth = _read3($reader, state);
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
      $o.dayOfMonth,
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

  static int _read1(JsonBodyReader $reader, DtoState state) {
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

  static num _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? amount;
    amount = state.number($reader.number(), path, 'amount', _messages);
    if (amount == null || amount is Undefined) $reader.giveUp();

    return amount as num;
  }

  static int _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? dayOfMonth;
    dayOfMonth = state.integer(
      $reader.integer(),
      path,
      'dayOfMonth',
      _messages,
    );
    if (dayOfMonth == null || dayOfMonth is Undefined) $reader.giveUp();

    return dayOfMonth as int;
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
  static CreateRecurring? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
    Object? categoryId,
    Object? amount,
    Object? dayOfMonth,
    Object? note,
    Object? accountId,
  ) {
    const List<Object> path = <Object>[];
    if (categoryId == null) $reader.giveUp();
    if (amount == null) $reader.giveUp();
    if (dayOfMonth == null) $reader.giveUp();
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x4970756f7267227b);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    writer.end(at);
    writer.integer(dto.groupId);
    at = writer.begin();
    writer.word(at, 0x6f6765746163222c);
    writer.word(at + 8, 0x3a2264497972);
    at += 14;
    at = writer.putInt(at, dto.categoryId);
    writer.word(at, 0x746e756f6d61222c);
    writer.word(at + 8, 0x3a22);
    at += 10;
    writer.end(at);
    writer.value(dto.amount);
    at = writer.begin();
    writer.word(at, 0x4d664f796164222c);
    writer.word(at + 8, 0x3a2268746e6f);
    at += 14;
    at = writer.putInt(at, dto.dayOfMonth);
    writer.word(at, 0x3a2265746f6e222c);
    at += 8;
    writer.end(at);
    writer.string(dto.note);
    at = writer.begin();
    writer.word(at, 0x6e756f636361222c);
    writer.word(at + 8, 0x3a22644974);
    at += 13;
    writer.end(at);
    writer.integer(dto.accountId);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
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

/// The values of a [CreateRecurring] while its JSON is read.
final class _$CreateRecurringDraft {
  Object? groupId = undefined;
  int? categoryId;
  num? amount;
  int? dayOfMonth;
  Object? note = undefined;
  Object? accountId = undefined;
}
