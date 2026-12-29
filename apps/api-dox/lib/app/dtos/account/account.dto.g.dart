// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'account.dto.dart';

// **************************************************************************
// DoxDtoGenerator
// **************************************************************************

// ignore_for_file: type=lint

/// The checks, the converter and the JSON Schema of [CreateAccount].
const DtoSchema<CreateAccount> $CreateAccountDto = _$CreateAccountDto();

class _$CreateAccountDto extends DtoSchema<CreateAccount>
    implements JsonObjectWriter, JsonObjectReader {
  const _$CreateAccountDto();

  static const Map<String, String> _messages = <String, String>{};

  static final RegExp _r0 = RegExp('^(?:[A-Z]{3})\$');
  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'name',
    'currency',
    'color',
    'includeInTotal',
    'isDefault',
  ]);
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
  CreateAccount? readObject(JsonBodyReader $reader, DtoState state) {
    String? name;
    String? currency;
    String? color;
    Object? includeInTotal = undefined;
    Object? isDefault = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x203a22656d616e22) {
        $p += 8;
      } else if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22656d616e22) {
        $p += 7;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      name = _read0($reader, state);
      $p = $reader.here;
      $last = 1;
      if ($reader.wordAt($p) == 0x6e6572727563222c &&
          $reader.wordAt($p + 4) == 0x3a2279636e657272) {
        $p += 12;
      } else if ($reader.wordAt($p) == 0x657272756322202c &&
          $reader.wordAt($p + 6) == 0x203a2279636e6572) {
        $p += 14;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      currency = _read1($reader, state);
      $p = $reader.here;
      $last = 2;
      if ($reader.wordAt($p) == 0x22726f6c6f63222c &&
          $reader.wordAt($p + 1) == 0x3a22726f6c6f6322) {
        $p += 9;
      } else if ($reader.wordAt($p) == 0x726f6c6f6322202c &&
          $reader.wordAt($p + 3) == 0x203a22726f6c6f63) {
        $p += 11;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      color = _read2($reader, state);
      $p = $reader.here;
      $last = 3;
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x64756c636e69222c &&
            $reader.wordAt($p + 8) == 0x6c61746f546e4965 &&
            $reader.wordAt($p + 10) == 0x3a226c61746f546e) {
          $p += 18;
        } else if ($reader.wordAt($p) == 0x756c636e6922202c &&
            $reader.wordAt($p + 8) == 0x61746f546e496564 &&
            $reader.wordAt($p + 12) == 0x203a226c61746f54) {
          $p += 20;
        }
        if ($p != $key) {
          {
            int $value = $reader.wordAt($p);
            bool $yes = ($value & 0xffffffff) == 0x65757274;
            if ($yes || ($value & 0xffffffffff) == 0x65736c6166) {
              includeInTotal = $yes;
              $p = $p + ($yes ? 4 : 5);
            } else {
              $reader.here = $p;
              includeInTotal = _read3($reader, state);
              $p = $reader.here;
            }
          }
          $last = 4;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x616665447369222c &&
            $reader.wordAt($p + 5) == 0x3a22746c75616665) {
          $p += 13;
        } else if ($reader.wordAt($p) == 0x666544736922202c &&
            $reader.wordAt($p + 7) == 0x203a22746c756166) {
          $p += 15;
        }
        if ($p != $key) {
          {
            int $value = $reader.wordAt($p);
            bool $yes = ($value & 0xffffffff) == 0x65757274;
            if ($yes || ($value & 0xffffffffff) == 0x65736c6166) {
              isDefault = $yes;
              $p = $p + ($yes ? 4 : 5);
            } else {
              $reader.here = $p;
              isDefault = _read4($reader, state);
              $p = $reader.here;
            }
          }
          $last = 5;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make(
        $reader,
        state,
        name,
        currency,
        color,
        includeInTotal,
        isDefault,
      );
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      name,
      currency,
      color,
      includeInTotal,
      isDefault,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static CreateAccount? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    String? name,
    String? currency,
    String? color,
    Object? includeInTotal,
    Object? isDefault,
  ) {
    _$CreateAccountDraft $o = _$CreateAccountDraft()
      ..name = name
      ..currency = currency
      ..color = color
      ..includeInTotal = includeInTotal
      ..isDefault = isDefault;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22656d616e22) {
            int $at = $reader.spaceAt($p + 7);
            $reader.here = $at;
            $o.name = _read0($reader, state);
            $p = $reader.here;
            $last = 1;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 1:
          if ($reader.wordAt($p) == 0x636e657272756322 &&
              $reader.wordAt($p + 3) == 0x3a2279636e657272) {
            int $at = $reader.spaceAt($p + 11);
            $reader.here = $at;
            $o.currency = _read1($reader, state);
            $p = $reader.here;
            $last = 2;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 2:
          if ($reader.wordAt($p) == 0x3a22726f6c6f6322) {
            int $at = $reader.spaceAt($p + 8);
            $reader.here = $at;
            $o.color = _read2($reader, state);
            $p = $reader.here;
            $last = 3;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 3:
          if ($reader.wordAt($p) == 0x6564756c636e6922 &&
              $reader.wordAt($p + 8) == 0x226c61746f546e49 &&
              $reader.wordAt($p + 9) == 0x3a226c61746f546e) {
            int $at = $reader.spaceAt($p + 17);
            {
              int $value = $reader.wordAt($at);
              bool $yes = ($value & 0xffffffff) == 0x65757274;
              if ($yes || ($value & 0xffffffffff) == 0x65736c6166) {
                $o.includeInTotal = $yes;
                $p = $at + ($yes ? 4 : 5);
                $last = 4;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.includeInTotal = _read3($reader, state);
                $p = $reader.here;
                $last = 4;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 4:
          if ($reader.wordAt($p) == 0x7561666544736922 &&
              $reader.wordAt($p + 4) == 0x3a22746c75616665) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.wordAt($at);
              bool $yes = ($value & 0xffffffff) == 0x65757274;
              if ($yes || ($value & 0xffffffffff) == 0x65736c6166) {
                $o.isDefault = $yes;
                $p = $at + ($yes ? 4 : 5);
                $last = 5;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.isDefault = _read4($reader, state);
                $p = $reader.here;
                $last = 5;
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
          $o.name = _read0($reader, state);
        case 1:
          $o.currency = _read1($reader, state);
        case 2:
          $o.color = _read2($reader, state);
        case 3:
          $o.includeInTotal = _read3($reader, state);
        case 4:
          $o.isDefault = _read4($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.name,
      $o.currency,
      $o.color,
      $o.includeInTotal,
      $o.isDefault,
    );
  }

  static String _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? name;
    name = state.string($reader.filled(), path, 'name', _messages, trim: true);
    if (name == null || name is Undefined) $reader.giveUp();

    return name as String;
  }

  static String _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? currency;
    currency = state.string(
      $reader.filled(),
      path,
      'currency',
      _messages,
      trim: true,
      textCase: 2,
    );
    if (currency == null || currency is Undefined) $reader.giveUp();

    return currency as String;
  }

  static String _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? color;
    color = state.string(
      $reader.filled(),
      path,
      'color',
      _messages,
      trim: true,
    );
    if (color == null || color is Undefined) $reader.giveUp();

    return color as String;
  }

  static Object? _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? includeInTotal;
    includeInTotal = state.boolean(
      $reader.boolean(),
      path,
      'includeInTotal',
      _messages,
    );

    return includeInTotal;
  }

  static Object? _read4(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? isDefault;
    isDefault = state.boolean($reader.boolean(), path, 'isDefault', _messages);

    return isDefault;
  }

  @pragma('vm:prefer-inline')
  static CreateAccount? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? name,
    Object? currency,
    Object? color,
    Object? includeInTotal,
    Object? isDefault,
  ) {
    const List<Object> path = <Object>[];
    if (name == null) $reader.giveUp();
    if (currency == null) $reader.giveUp();
    if (color == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a22656d616e227b);
    writer.word(at + 8, 0x22);
    at += 9;
    at = writer.putText(at, dto.name);
    writer.word(at, 0x6572727563222c22);
    writer.word(at + 8, 0x223a2279636e);
    at += 14;
    at = writer.putText(at, dto.currency);
    writer.word(at, 0x726f6c6f63222c22);
    writer.word(at + 8, 0x223a22);
    at += 11;
    at = writer.putText(at, dto.color);
    writer.word(at, 0x756c636e69222c22);
    writer.word(at + 8, 0x61746f546e496564);
    writer.word(at + 16, 0x3a226c);
    at += 19;
    writer.end(at);
    writer.boolean(dto.includeInTotal);
    at = writer.begin();
    writer.word(at, 0x616665447369222c);
    writer.word(at + 8, 0x3a22746c75);
    at += 13;
    writer.end(at);
    writer.boolean(dto.isDefault);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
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

/// The values of a [CreateAccount] while its JSON is read.
final class _$CreateAccountDraft {
  String? name;
  String? currency;
  String? color;
  Object? includeInTotal = undefined;
  Object? isDefault = undefined;
}

/// The checks, the converter and the JSON Schema of [UpdateAccount].
const DtoSchema<UpdateAccount> $UpdateAccountDto = _$UpdateAccountDto();

class _$UpdateAccountDto extends DtoSchema<UpdateAccount>
    implements JsonObjectWriter, JsonObjectReader {
  const _$UpdateAccountDto();

  static const Map<String, String> _messages = <String, String>{};

  static final RegExp _r0 = RegExp('^(?:[A-Z]{3})\$');
  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'accountId',
    'name',
    'currency',
    'color',
    'includeInTotal',
    'isDefault',
  ]);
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
  UpdateAccount? readObject(JsonBodyReader $reader, DtoState state) {
    Object? accountId = undefined;
    Object? name = undefined;
    Object? currency = undefined;
    Object? color = undefined;
    Object? includeInTotal = undefined;
    Object? isDefault = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x746e756f63636122 &&
            $reader.wordAt($p + 5) == 0x203a226449746e75) {
          $p += 13;
        } else if ($reader.wordAt($p) == 0x746e756f63636122 &&
            $reader.wordAt($p + 4) == 0x3a226449746e756f) {
          $p += 12;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              accountId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              accountId = _read0($reader, state);
              $p = $reader.here;
            }
          }
          $last = 1;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x3a22656d616e222c) {
          $p += 8;
        } else if ($reader.wordAt($p) == 0x22656d616e22202c &&
            $reader.wordAt($p + 2) == 0x203a22656d616e22) {
          $p += 10;
        }
        if ($p != $key) {
          $reader.here = $p;
          name = _read1($reader, state);
          $p = $reader.here;
          $last = 2;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x6e6572727563222c &&
            $reader.wordAt($p + 4) == 0x3a2279636e657272) {
          $p += 12;
        } else if ($reader.wordAt($p) == 0x657272756322202c &&
            $reader.wordAt($p + 6) == 0x203a2279636e6572) {
          $p += 14;
        }
        if ($p != $key) {
          $reader.here = $p;
          currency = _read2($reader, state);
          $p = $reader.here;
          $last = 3;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x22726f6c6f63222c &&
            $reader.wordAt($p + 1) == 0x3a22726f6c6f6322) {
          $p += 9;
        } else if ($reader.wordAt($p) == 0x726f6c6f6322202c &&
            $reader.wordAt($p + 3) == 0x203a22726f6c6f63) {
          $p += 11;
        }
        if ($p != $key) {
          $reader.here = $p;
          color = _read3($reader, state);
          $p = $reader.here;
          $last = 4;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x64756c636e69222c &&
            $reader.wordAt($p + 8) == 0x6c61746f546e4965 &&
            $reader.wordAt($p + 10) == 0x3a226c61746f546e) {
          $p += 18;
        } else if ($reader.wordAt($p) == 0x756c636e6922202c &&
            $reader.wordAt($p + 8) == 0x61746f546e496564 &&
            $reader.wordAt($p + 12) == 0x203a226c61746f54) {
          $p += 20;
        }
        if ($p != $key) {
          {
            int $value = $reader.wordAt($p);
            bool $yes = ($value & 0xffffffff) == 0x65757274;
            if ($yes || ($value & 0xffffffffff) == 0x65736c6166) {
              includeInTotal = $yes;
              $p = $p + ($yes ? 4 : 5);
            } else {
              $reader.here = $p;
              includeInTotal = _read4($reader, state);
              $p = $reader.here;
            }
          }
          $last = 5;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x616665447369222c &&
            $reader.wordAt($p + 5) == 0x3a22746c75616665) {
          $p += 13;
        } else if ($reader.wordAt($p) == 0x666544736922202c &&
            $reader.wordAt($p + 7) == 0x203a22746c756166) {
          $p += 15;
        }
        if ($p != $key) {
          {
            int $value = $reader.wordAt($p);
            bool $yes = ($value & 0xffffffff) == 0x65757274;
            if ($yes || ($value & 0xffffffffff) == 0x65736c6166) {
              isDefault = $yes;
              $p = $p + ($yes ? 4 : 5);
            } else {
              $reader.here = $p;
              isDefault = _read5($reader, state);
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
        accountId,
        name,
        currency,
        color,
        includeInTotal,
        isDefault,
      );
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      accountId,
      name,
      currency,
      color,
      includeInTotal,
      isDefault,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static UpdateAccount? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? accountId,
    Object? name,
    Object? currency,
    Object? color,
    Object? includeInTotal,
    Object? isDefault,
  ) {
    _$UpdateAccountDraft $o = _$UpdateAccountDraft()
      ..accountId = accountId
      ..name = name
      ..currency = currency
      ..color = color
      ..includeInTotal = includeInTotal
      ..isDefault = isDefault;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x746e756f63636122 &&
              $reader.wordAt($p + 4) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.accountId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.accountId = _read0($reader, state);
                $p = $reader.here;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a22656d616e22) {
            int $at = $reader.spaceAt($p + 7);
            $reader.here = $at;
            $o.name = _read1($reader, state);
            $p = $reader.here;
            $last = 2;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 2:
          if ($reader.wordAt($p) == 0x636e657272756322 &&
              $reader.wordAt($p + 3) == 0x3a2279636e657272) {
            int $at = $reader.spaceAt($p + 11);
            $reader.here = $at;
            $o.currency = _read2($reader, state);
            $p = $reader.here;
            $last = 3;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 3:
          if ($reader.wordAt($p) == 0x3a22726f6c6f6322) {
            int $at = $reader.spaceAt($p + 8);
            $reader.here = $at;
            $o.color = _read3($reader, state);
            $p = $reader.here;
            $last = 4;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 4:
          if ($reader.wordAt($p) == 0x6564756c636e6922 &&
              $reader.wordAt($p + 8) == 0x226c61746f546e49 &&
              $reader.wordAt($p + 9) == 0x3a226c61746f546e) {
            int $at = $reader.spaceAt($p + 17);
            {
              int $value = $reader.wordAt($at);
              bool $yes = ($value & 0xffffffff) == 0x65757274;
              if ($yes || ($value & 0xffffffffff) == 0x65736c6166) {
                $o.includeInTotal = $yes;
                $p = $at + ($yes ? 4 : 5);
                $last = 5;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.includeInTotal = _read4($reader, state);
                $p = $reader.here;
                $last = 5;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 5:
          if ($reader.wordAt($p) == 0x7561666544736922 &&
              $reader.wordAt($p + 4) == 0x3a22746c75616665) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.wordAt($at);
              bool $yes = ($value & 0xffffffff) == 0x65757274;
              if ($yes || ($value & 0xffffffffff) == 0x65736c6166) {
                $o.isDefault = $yes;
                $p = $at + ($yes ? 4 : 5);
                $last = 6;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.isDefault = _read5($reader, state);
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
          $o.accountId = _read0($reader, state);
        case 1:
          $o.name = _read1($reader, state);
        case 2:
          $o.currency = _read2($reader, state);
        case 3:
          $o.color = _read3($reader, state);
        case 4:
          $o.includeInTotal = _read4($reader, state);
        case 5:
          $o.isDefault = _read5($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.accountId,
      $o.name,
      $o.currency,
      $o.color,
      $o.includeInTotal,
      $o.isDefault,
    );
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? accountId;
    accountId = state.integer($reader.integer(), path, 'accountId', _messages);

    return accountId;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? name;
    name = state.string($reader.filled(), path, 'name', _messages, trim: true);

    return name;
  }

  static Object? _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? currency;
    currency = state.string(
      $reader.filled(),
      path,
      'currency',
      _messages,
      trim: true,
      textCase: 2,
    );

    return currency;
  }

  static Object? _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? color;
    color = state.string(
      $reader.filled(),
      path,
      'color',
      _messages,
      trim: true,
    );

    return color;
  }

  static Object? _read4(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? includeInTotal;
    includeInTotal = state.boolean(
      $reader.boolean(),
      path,
      'includeInTotal',
      _messages,
    );

    return includeInTotal;
  }

  static Object? _read5(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? isDefault;
    isDefault = state.boolean($reader.boolean(), path, 'isDefault', _messages);

    return isDefault;
  }

  @pragma('vm:prefer-inline')
  static UpdateAccount? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? accountId,
    Object? name,
    Object? currency,
    Object? color,
    Object? includeInTotal,
    Object? isDefault,
  ) {
    const List<Object> path = <Object>[];
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x6e756f636361227b);
    writer.word(at + 8, 0x3a22644974);
    at += 13;
    writer.end(at);
    writer.integer(dto.accountId);
    at = writer.begin();
    writer.word(at, 0x3a22656d616e222c);
    at += 8;
    writer.end(at);
    writer.string(dto.name);
    at = writer.begin();
    writer.word(at, 0x6e6572727563222c);
    writer.word(at + 8, 0x3a227963);
    at += 12;
    writer.end(at);
    writer.string(dto.currency);
    at = writer.begin();
    writer.word(at, 0x22726f6c6f63222c);
    writer.word(at + 8, 0x3a);
    at += 9;
    writer.end(at);
    writer.string(dto.color);
    at = writer.begin();
    writer.word(at, 0x64756c636e69222c);
    writer.word(at + 8, 0x6c61746f546e4965);
    writer.word(at + 16, 0x3a22);
    at += 18;
    writer.end(at);
    writer.boolean(dto.includeInTotal);
    at = writer.begin();
    writer.word(at, 0x616665447369222c);
    writer.word(at + 8, 0x3a22746c75);
    at += 13;
    writer.end(at);
    writer.boolean(dto.isDefault);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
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

/// The values of a [UpdateAccount] while its JSON is read.
final class _$UpdateAccountDraft {
  Object? accountId = undefined;
  Object? name = undefined;
  Object? currency = undefined;
  Object? color = undefined;
  Object? includeInTotal = undefined;
  Object? isDefault = undefined;
}

/// The checks, the converter and the JSON Schema of [CreateEntry].
const DtoSchema<CreateEntry> $CreateEntryDto = _$CreateEntryDto();

class _$CreateEntryDto extends DtoSchema<CreateEntry>
    implements JsonObjectWriter, JsonObjectReader {
  const _$CreateEntryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'accountId',
    'amount',
    'occurredOn',
    'note',
  ]);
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
  CreateEntry? readObject(JsonBodyReader $reader, DtoState state) {
    Object? accountId = undefined;
    num? amount;
    String? occurredOn;
    Object? note = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x746e756f63636122 &&
            $reader.wordAt($p + 5) == 0x203a226449746e75) {
          $p += 13;
        } else if ($reader.wordAt($p) == 0x746e756f63636122 &&
            $reader.wordAt($p + 4) == 0x3a226449746e756f) {
          $p += 12;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              accountId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              accountId = _read0($reader, state);
              $p = $reader.here;
            }
          }
          $last = 1;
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
      amount = _read1($reader, state);
      $p = $reader.here;
      $last = 2;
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
        occurredOn = _read2($reader, state);
        $p = $reader.here;
      }
      $last = 3;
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
          note = _read3($reader, state);
          $p = $reader.here;
          $last = 4;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, accountId, amount, occurredOn, note);
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      accountId,
      amount,
      occurredOn,
      note,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static CreateEntry? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? accountId,
    num? amount,
    String? occurredOn,
    Object? note,
  ) {
    _$CreateEntryDraft $o = _$CreateEntryDraft()
      ..accountId = accountId
      ..amount = amount
      ..occurredOn = occurredOn
      ..note = note;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x746e756f63636122 &&
              $reader.wordAt($p + 4) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.accountId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.accountId = _read0($reader, state);
                $p = $reader.here;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x22746e756f6d6122 &&
              $reader.wordAt($p + 1) == 0x3a22746e756f6d61) {
            int $at = $reader.spaceAt($p + 9);
            $reader.here = $at;
            $o.amount = _read1($reader, state);
            $p = $reader.here;
            $last = 2;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 2:
          if ($reader.wordAt($p) == 0x6572727563636f22 &&
              $reader.wordAt($p + 5) == 0x3a226e4f64657272) {
            int $at = $reader.spaceAt($p + 13);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.occurredOn = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 3;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 3:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a2265746f6e22) {
            int $at = $reader.spaceAt($p + 7);
            $reader.here = $at;
            $o.note = _read3($reader, state);
            $p = $reader.here;
            $last = 4;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.accountId = _read0($reader, state);
        case 1:
          $o.amount = _read1($reader, state);
        case 2:
          $o.occurredOn = _read2($reader, state);
        case 3:
          $o.note = _read3($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.accountId,
      $o.amount,
      $o.occurredOn,
      $o.note,
    );
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? accountId;
    accountId = state.integer($reader.integer(), path, 'accountId', _messages);

    return accountId;
  }

  static num _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? amount;
    amount = state.number($reader.number(), path, 'amount', _messages);
    if (amount == null || amount is Undefined) $reader.giveUp();

    return amount as num;
  }

  static String _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? occurredOn;
    occurredOn = state.string($reader.filled(), path, 'occurredOn', _messages);
    if (occurredOn == null || occurredOn is Undefined) $reader.giveUp();

    return occurredOn as String;
  }

  static Object? _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? note;
    note = state.string($reader.filled(), path, 'note', _messages, trim: true);

    return note;
  }

  @pragma('vm:prefer-inline')
  static CreateEntry? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? accountId,
    Object? amount,
    Object? occurredOn,
    Object? note,
  ) {
    const List<Object> path = <Object>[];
    if (amount == null) $reader.giveUp();
    if (occurredOn == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x6e756f636361227b);
    writer.word(at + 8, 0x3a22644974);
    at += 13;
    writer.end(at);
    writer.integer(dto.accountId);
    at = writer.begin();
    writer.word(at, 0x746e756f6d61222c);
    writer.word(at + 8, 0x3a22);
    at += 10;
    writer.end(at);
    writer.value(dto.amount);
    at = writer.begin();
    writer.word(at, 0x72727563636f222c);
    writer.word(at + 8, 0x223a226e4f6465);
    at += 15;
    at = writer.putText(at, dto.occurredOn);
    writer.word(at, 0x2265746f6e222c22);
    writer.word(at + 8, 0x3a);
    at += 9;
    writer.end(at);
    writer.string(dto.note);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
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

/// The values of a [CreateEntry] while its JSON is read.
final class _$CreateEntryDraft {
  Object? accountId = undefined;
  num? amount;
  String? occurredOn;
  Object? note = undefined;
}

/// The checks, the converter and the JSON Schema of [UpdateEntry].
const DtoSchema<UpdateEntry> $UpdateEntryDto = _$UpdateEntryDto();

class _$UpdateEntryDto extends DtoSchema<UpdateEntry>
    implements JsonObjectWriter, JsonObjectReader {
  const _$UpdateEntryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'accountId',
    'entryId',
    'toAccountId',
    'amount',
    'occurredOn',
    'note',
  ]);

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
  UpdateEntry? readObject(JsonBodyReader $reader, DtoState state) {
    Object? accountId = undefined;
    Object? entryId = undefined;
    Object? toAccountId = undefined;
    Object? amount = undefined;
    Object? occurredOn = undefined;
    Object? note = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x746e756f63636122 &&
            $reader.wordAt($p + 5) == 0x203a226449746e75) {
          $p += 13;
        } else if ($reader.wordAt($p) == 0x746e756f63636122 &&
            $reader.wordAt($p + 4) == 0x3a226449746e756f) {
          $p += 12;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              accountId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              accountId = _read0($reader, state);
              $p = $reader.here;
            }
          }
          $last = 1;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x497972746e65222c &&
            $reader.wordAt($p + 3) == 0x3a2264497972746e) {
          $p += 11;
        } else if ($reader.wordAt($p) == 0x7972746e6522202c &&
            $reader.wordAt($p + 5) == 0x203a226449797274) {
          $p += 13;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              entryId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              entryId = _read1($reader, state);
              $p = $reader.here;
            }
          }
          $last = 2;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x6f6363416f74222c &&
            $reader.wordAt($p + 7) == 0x3a226449746e756f) {
          $p += 15;
        } else if ($reader.wordAt($p) == 0x6363416f7422202c &&
            $reader.wordAt($p + 8) == 0x3a226449746e756f &&
            $reader.wordAt($p + 9) == 0x203a226449746e75) {
          $p += 17;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              toAccountId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              toAccountId = _read2($reader, state);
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
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make(
        $reader,
        state,
        accountId,
        entryId,
        toAccountId,
        amount,
        occurredOn,
        note,
      );
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      accountId,
      entryId,
      toAccountId,
      amount,
      occurredOn,
      note,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static UpdateEntry? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? accountId,
    Object? entryId,
    Object? toAccountId,
    Object? amount,
    Object? occurredOn,
    Object? note,
  ) {
    _$UpdateEntryDraft $o = _$UpdateEntryDraft()
      ..accountId = accountId
      ..entryId = entryId
      ..toAccountId = toAccountId
      ..amount = amount
      ..occurredOn = occurredOn
      ..note = note;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x746e756f63636122 &&
              $reader.wordAt($p + 4) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.accountId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.accountId = _read0($reader, state);
                $p = $reader.here;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x64497972746e6522 &&
              $reader.wordAt($p + 2) == 0x3a2264497972746e) {
            int $at = $reader.spaceAt($p + 10);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.entryId = $value;
                $p = $reader.to;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.entryId = _read1($reader, state);
                $p = $reader.here;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 2:
          if ($reader.wordAt($p) == 0x756f6363416f7422 &&
              $reader.wordAt($p + 6) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 14);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.toAccountId = $value;
                $p = $reader.to;
                $last = 3;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.toAccountId = _read2($reader, state);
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
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.accountId = _read0($reader, state);
        case 1:
          $o.entryId = _read1($reader, state);
        case 2:
          $o.toAccountId = _read2($reader, state);
        case 3:
          $o.amount = _read3($reader, state);
        case 4:
          $o.occurredOn = _read4($reader, state);
        case 5:
          $o.note = _read5($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.accountId,
      $o.entryId,
      $o.toAccountId,
      $o.amount,
      $o.occurredOn,
      $o.note,
    );
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? accountId;
    accountId = state.integer($reader.integer(), path, 'accountId', _messages);

    return accountId;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? entryId;
    entryId = state.integer($reader.integer(), path, 'entryId', _messages);

    return entryId;
  }

  static Object? _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? toAccountId;
    toAccountId = state.integer(
      $reader.integer(),
      path,
      'toAccountId',
      _messages,
    );

    return toAccountId;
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

  @pragma('vm:prefer-inline')
  static UpdateEntry? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? accountId,
    Object? entryId,
    Object? toAccountId,
    Object? amount,
    Object? occurredOn,
    Object? note,
  ) {
    const List<Object> path = <Object>[];
    $reader.end();
    int issuesBefore = state.issues.length;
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

/// The values of a [UpdateEntry] while its JSON is read.
final class _$UpdateEntryDraft {
  Object? accountId = undefined;
  Object? entryId = undefined;
  Object? toAccountId = undefined;
  Object? amount = undefined;
  Object? occurredOn = undefined;
  Object? note = undefined;
}

/// The checks, the converter and the JSON Schema of [SetAccountOrder].
const DtoSchema<SetAccountOrder> $SetAccountOrderDto = _$SetAccountOrderDto();

class _$SetAccountOrderDto extends DtoSchema<SetAccountOrder>
    implements JsonObjectWriter, JsonObjectReader {
  const _$SetAccountOrderDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['ids']);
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
  SetAccountOrder? readObject(JsonBodyReader $reader, DtoState state) {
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
  static SetAccountOrder? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    List<int>? ids,
  ) {
    _$SetAccountOrderDraft $o = _$SetAccountOrderDraft()..ids = ids;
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
          $reader.skip();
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
  static SetAccountOrder? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? ids,
  ) {
    if (ids == null || state.emptyList(ids)) $reader.giveUp();
    $reader.end();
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

/// The values of a [SetAccountOrder] while its JSON is read.
final class _$SetAccountOrderDraft {
  List<int>? ids;
}

/// The checks, the converter and the JSON Schema of [Transfer].
const DtoSchema<Transfer> $TransferDto = _$TransferDto();

class _$TransferDto extends DtoSchema<Transfer>
    implements JsonObjectWriter, JsonObjectReader {
  const _$TransferDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'fromAccountId',
    'toAccountId',
    'amount',
    'toAmount',
    'occurredOn',
    'note',
  ]);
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
  Transfer? readObject(JsonBodyReader $reader, DtoState state) {
    int? fromAccountId;
    int? toAccountId;
    num? amount;
    Object? toAmount = undefined;
    String? occurredOn;
    Object? note = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x6363416d6f726622 &&
          $reader.wordAt($p + 8) == 0x3a226449746e756f &&
          $reader.wordAt($p + 9) == 0x203a226449746e75) {
        $p += 17;
      } else if ($reader.wordAt($p) == 0x6363416d6f726622 &&
          $reader.wordAt($p + 8) == 0x3a226449746e756f) {
        $p += 16;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          fromAccountId = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          fromAccountId = _read0($reader, state);
          $p = $reader.here;
        }
      }
      $last = 1;
      if ($reader.wordAt($p) == 0x6f6363416f74222c &&
          $reader.wordAt($p + 7) == 0x3a226449746e756f) {
        $p += 15;
      } else if ($reader.wordAt($p) == 0x6363416f7422202c &&
          $reader.wordAt($p + 8) == 0x3a226449746e756f &&
          $reader.wordAt($p + 9) == 0x203a226449746e75) {
        $p += 17;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          toAccountId = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          toAccountId = _read1($reader, state);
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
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x756f6d416f74222c &&
            $reader.wordAt($p + 4) == 0x3a22746e756f6d41) {
          $p += 12;
        } else if ($reader.wordAt($p) == 0x6f6d416f7422202c &&
            $reader.wordAt($p + 6) == 0x203a22746e756f6d) {
          $p += 14;
        }
        if ($p != $key) {
          $reader.here = $p;
          toAmount = _read3($reader, state);
          $p = $reader.here;
          $last = 4;
        }
      }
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
        occurredOn = _read4($reader, state);
        $p = $reader.here;
      }
      $last = 5;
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
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make(
        $reader,
        state,
        fromAccountId,
        toAccountId,
        amount,
        toAmount,
        occurredOn,
        note,
      );
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      fromAccountId,
      toAccountId,
      amount,
      toAmount,
      occurredOn,
      note,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static Transfer? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    int? fromAccountId,
    int? toAccountId,
    num? amount,
    Object? toAmount,
    String? occurredOn,
    Object? note,
  ) {
    _$TransferDraft $o = _$TransferDraft()
      ..fromAccountId = fromAccountId
      ..toAccountId = toAccountId
      ..amount = amount
      ..toAmount = toAmount
      ..occurredOn = occurredOn
      ..note = note;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x6363416d6f726622 &&
              $reader.wordAt($p + 8) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 16);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.fromAccountId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x756f6363416f7422 &&
              $reader.wordAt($p + 6) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 14);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.toAccountId = $value;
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
          if ($reader.wordAt($p) == 0x6e756f6d416f7422 &&
              $reader.wordAt($p + 3) == 0x3a22746e756f6d41) {
            int $at = $reader.spaceAt($p + 11);
            $reader.here = $at;
            $o.toAmount = _read3($reader, state);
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
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.fromAccountId = _read0($reader, state);
        case 1:
          $o.toAccountId = _read1($reader, state);
        case 2:
          $o.amount = _read2($reader, state);
        case 3:
          $o.toAmount = _read3($reader, state);
        case 4:
          $o.occurredOn = _read4($reader, state);
        case 5:
          $o.note = _read5($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.fromAccountId,
      $o.toAccountId,
      $o.amount,
      $o.toAmount,
      $o.occurredOn,
      $o.note,
    );
  }

  static int _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? fromAccountId;
    fromAccountId = state.integer(
      $reader.integer(),
      path,
      'fromAccountId',
      _messages,
    );
    if (fromAccountId == null || fromAccountId is Undefined) $reader.giveUp();

    return fromAccountId as int;
  }

  static int _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? toAccountId;
    toAccountId = state.integer(
      $reader.integer(),
      path,
      'toAccountId',
      _messages,
    );
    if (toAccountId == null || toAccountId is Undefined) $reader.giveUp();

    return toAccountId as int;
  }

  static num _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? amount;
    amount = state.number($reader.number(), path, 'amount', _messages);
    if (amount == null || amount is Undefined) $reader.giveUp();

    return amount as num;
  }

  static Object? _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? toAmount;
    toAmount = state.number($reader.number(), path, 'toAmount', _messages);

    return toAmount;
  }

  static String _read4(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? occurredOn;
    occurredOn = state.string($reader.filled(), path, 'occurredOn', _messages);
    if (occurredOn == null || occurredOn is Undefined) $reader.giveUp();

    return occurredOn as String;
  }

  static Object? _read5(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? note;
    note = state.string($reader.filled(), path, 'note', _messages, trim: true);

    return note;
  }

  @pragma('vm:prefer-inline')
  static Transfer? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? fromAccountId,
    Object? toAccountId,
    Object? amount,
    Object? toAmount,
    Object? occurredOn,
    Object? note,
  ) {
    const List<Object> path = <Object>[];
    if (fromAccountId == null) $reader.giveUp();
    if (toAccountId == null) $reader.giveUp();
    if (amount == null) $reader.giveUp();
    if (occurredOn == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x63416d6f7266227b);
    writer.word(at + 8, 0x226449746e756f63);
    writer.word(at + 16, 0x3a);
    at += 17;
    at = writer.putInt(at, dto.fromAccountId);
    writer.word(at, 0x6f6363416f74222c);
    writer.word(at + 8, 0x3a226449746e75);
    at += 15;
    at = writer.putInt(at, dto.toAccountId);
    writer.word(at, 0x746e756f6d61222c);
    writer.word(at + 8, 0x3a22);
    at += 10;
    writer.end(at);
    writer.value(dto.amount);
    at = writer.begin();
    writer.word(at, 0x756f6d416f74222c);
    writer.word(at + 8, 0x3a22746e);
    at += 12;
    writer.end(at);
    writer.value(dto.toAmount);
    at = writer.begin();
    writer.word(at, 0x72727563636f222c);
    writer.word(at + 8, 0x223a226e4f6465);
    at += 15;
    at = writer.putText(at, dto.occurredOn);
    writer.word(at, 0x2265746f6e222c22);
    writer.word(at + 8, 0x3a);
    at += 9;
    writer.end(at);
    writer.string(dto.note);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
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

/// The values of a [Transfer] while its JSON is read.
final class _$TransferDraft {
  int? fromAccountId;
  int? toAccountId;
  num? amount;
  Object? toAmount = undefined;
  String? occurredOn;
  Object? note = undefined;
}

/// The checks, the converter and the JSON Schema of [AdjustBalance].
const DtoSchema<AdjustBalance> $AdjustBalanceDto = _$AdjustBalanceDto();

class _$AdjustBalanceDto extends DtoSchema<AdjustBalance>
    implements JsonObjectWriter, JsonObjectReader {
  const _$AdjustBalanceDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'accountId',
    'balance',
    'occurredOn',
    'note',
  ]);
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
  AdjustBalance? readObject(JsonBodyReader $reader, DtoState state) {
    Object? accountId = undefined;
    num? balance;
    String? occurredOn;
    Object? note = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x746e756f63636122 &&
            $reader.wordAt($p + 5) == 0x203a226449746e75) {
          $p += 13;
        } else if ($reader.wordAt($p) == 0x746e756f63636122 &&
            $reader.wordAt($p + 4) == 0x3a226449746e756f) {
          $p += 12;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              accountId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              accountId = _read0($reader, state);
              $p = $reader.here;
            }
          }
          $last = 1;
        }
      }
      if ($reader.wordAt($p) == 0x636e616c6162222c &&
          $reader.wordAt($p + 3) == 0x3a2265636e616c61) {
        $p += 11;
      } else if ($reader.wordAt($p) == 0x6e616c616222202c &&
          $reader.wordAt($p + 5) == 0x203a2265636e616c) {
        $p += 13;
      } else {
        break inOrder;
      }
      $reader.here = $p;
      balance = _read1($reader, state);
      $p = $reader.here;
      $last = 2;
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
        occurredOn = _read2($reader, state);
        $p = $reader.here;
      }
      $last = 3;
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
          note = _read3($reader, state);
          $p = $reader.here;
          $last = 4;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, accountId, balance, occurredOn, note);
    }
    return _readRest(
      $reader,
      state,
      $last,
      $p,
      accountId,
      balance,
      occurredOn,
      note,
    );
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static AdjustBalance? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? accountId,
    num? balance,
    String? occurredOn,
    Object? note,
  ) {
    _$AdjustBalanceDraft $o = _$AdjustBalanceDraft()
      ..accountId = accountId
      ..balance = balance
      ..occurredOn = occurredOn
      ..note = note;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x746e756f63636122 &&
              $reader.wordAt($p + 4) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.accountId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.accountId = _read0($reader, state);
                $p = $reader.here;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x65636e616c616222 &&
              $reader.wordAt($p + 2) == 0x3a2265636e616c61) {
            int $at = $reader.spaceAt($p + 10);
            $reader.here = $at;
            $o.balance = _read1($reader, state);
            $p = $reader.here;
            $last = 2;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 2:
          if ($reader.wordAt($p) == 0x6572727563636f22 &&
              $reader.wordAt($p + 5) == 0x3a226e4f64657272) {
            int $at = $reader.spaceAt($p + 13);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.occurredOn = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 3;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
        case 3:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a2265746f6e22) {
            int $at = $reader.spaceAt($p + 7);
            $reader.here = $at;
            $o.note = _read3($reader, state);
            $p = $reader.here;
            $last = 4;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.accountId = _read0($reader, state);
        case 1:
          $o.balance = _read1($reader, state);
        case 2:
          $o.occurredOn = _read2($reader, state);
        case 3:
          $o.note = _read3($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make(
      $reader,
      state,
      $o.accountId,
      $o.balance,
      $o.occurredOn,
      $o.note,
    );
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? accountId;
    accountId = state.integer($reader.integer(), path, 'accountId', _messages);

    return accountId;
  }

  static num _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? balance;
    balance = state.number($reader.number(), path, 'balance', _messages);
    if (balance == null || balance is Undefined) $reader.giveUp();

    return balance as num;
  }

  static String _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? occurredOn;
    occurredOn = state.string($reader.filled(), path, 'occurredOn', _messages);
    if (occurredOn == null || occurredOn is Undefined) $reader.giveUp();

    return occurredOn as String;
  }

  static Object? _read3(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? note;
    note = state.string($reader.filled(), path, 'note', _messages, trim: true);

    return note;
  }

  @pragma('vm:prefer-inline')
  static AdjustBalance? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? accountId,
    Object? balance,
    Object? occurredOn,
    Object? note,
  ) {
    const List<Object> path = <Object>[];
    if (balance == null) $reader.giveUp();
    if (occurredOn == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x6e756f636361227b);
    writer.word(at + 8, 0x3a22644974);
    at += 13;
    writer.end(at);
    writer.integer(dto.accountId);
    at = writer.begin();
    writer.word(at, 0x636e616c6162222c);
    writer.word(at + 8, 0x3a2265);
    at += 11;
    writer.end(at);
    writer.value(dto.balance);
    at = writer.begin();
    writer.word(at, 0x72727563636f222c);
    writer.word(at + 8, 0x223a226e4f6465);
    at += 15;
    at = writer.putText(at, dto.occurredOn);
    writer.word(at, 0x2265746f6e222c22);
    writer.word(at + 8, 0x3a);
    at += 9;
    writer.end(at);
    writer.string(dto.note);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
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

/// The values of a [AdjustBalance] while its JSON is read.
final class _$AdjustBalanceDraft {
  Object? accountId = undefined;
  num? balance;
  String? occurredOn;
  Object? note = undefined;
}

/// The checks, the converter and the JSON Schema of [SetDefaultAccount].
const DtoSchema<SetDefaultAccount> $SetDefaultAccountDto =
    _$SetDefaultAccountDto();

class _$SetDefaultAccountDto extends DtoSchema<SetDefaultAccount>
    implements JsonObjectWriter, JsonObjectReader {
  const _$SetDefaultAccountDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'groupId',
    'accountId',
  ]);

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
  SetDefaultAccount? readObject(JsonBodyReader $reader, DtoState state) {
    Object? groupId = undefined;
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
              accountId = _read1($reader, state);
              $p = $reader.here;
            }
          }
          $last = 2;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, groupId, accountId);
    }
    return _readRest($reader, state, $last, $p, groupId, accountId);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static SetDefaultAccount? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? groupId,
    Object? accountId,
  ) {
    _$SetDefaultAccountDraft $o = _$SetDefaultAccountDraft()
      ..groupId = groupId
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
          if ($reader.wordAt($p) == 0x746e756f63636122 &&
              $reader.wordAt($p + 4) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.accountId = $value;
                $p = $reader.to;
                $last = 2;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.accountId = _read1($reader, state);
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
          $o.accountId = _read1($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.groupId, $o.accountId);
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? groupId;
    groupId = state.integer($reader.integer(), path, 'groupId', _messages);

    return groupId;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? accountId;
    accountId = state.integer($reader.integer(), path, 'accountId', _messages);

    return accountId;
  }

  @pragma('vm:prefer-inline')
  static SetDefaultAccount? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? groupId,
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

/// The values of a [SetDefaultAccount] while its JSON is read.
final class _$SetDefaultAccountDraft {
  Object? groupId = undefined;
  Object? accountId = undefined;
}

/// The checks, the converter and the JSON Schema of [PageQuery].
const DtoSchema<PageQuery> $PageQueryDto = _$PageQueryDto();

class _$PageQueryDto extends DtoSchema<PageQuery>
    implements JsonObjectWriter, JsonObjectReader {
  const _$PageQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'accountId',
    'limit',
    'offset',
  ]);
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
  PageQuery? readObject(JsonBodyReader $reader, DtoState state) {
    Object? accountId = undefined;
    Object? limit = undefined;
    Object? offset = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x746e756f63636122 &&
            $reader.wordAt($p + 5) == 0x203a226449746e75) {
          $p += 13;
        } else if ($reader.wordAt($p) == 0x746e756f63636122 &&
            $reader.wordAt($p + 4) == 0x3a226449746e756f) {
          $p += 12;
        }
        if ($p != $key) {
          {
            int $value = $reader.integerAt($p);
            if ($reader.to != 0) {
              accountId = $value;
              $p = $reader.to;
            } else {
              $reader.here = $p;
              accountId = _read0($reader, state);
              $p = $reader.here;
            }
          }
          $last = 1;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x2274696d696c222c &&
            $reader.wordAt($p + 1) == 0x3a2274696d696c22) {
          $p += 9;
        } else if ($reader.wordAt($p) == 0x74696d696c22202c &&
            $reader.wordAt($p + 3) == 0x203a2274696d696c) {
          $p += 11;
        }
        if ($p != $key) {
          $reader.here = $p;
          limit = _read1($reader, state);
          $p = $reader.here;
          $last = 2;
        }
      }
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x74657366666f222c &&
            $reader.wordAt($p + 2) == 0x3a2274657366666f) {
          $p += 10;
        } else if ($reader.wordAt($p) == 0x657366666f22202c &&
            $reader.wordAt($p + 4) == 0x203a227465736666) {
          $p += 12;
        }
        if ($p != $key) {
          $reader.here = $p;
          offset = _read2($reader, state);
          $p = $reader.here;
          $last = 3;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, accountId, limit, offset);
    }
    return _readRest($reader, state, $last, $p, accountId, limit, offset);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static PageQuery? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? accountId,
    Object? limit,
    Object? offset,
  ) {
    _$PageQueryDraft $o = _$PageQueryDraft()
      ..accountId = accountId
      ..limit = limit
      ..offset = offset;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x746e756f63636122 &&
              $reader.wordAt($p + 4) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.accountId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              } else {
                $reader.here = $at;
                $o.accountId = _read0($reader, state);
                $p = $reader.here;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x3a2274696d696c22) {
            int $at = $reader.spaceAt($p + 8);
            $reader.here = $at;
            $o.limit = _read1($reader, state);
            $p = $reader.here;
            $last = 2;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
        case 2:
          if ($reader.wordAt($p) == 0x2274657366666f22 &&
              $reader.wordAt($p + 1) == 0x3a2274657366666f) {
            int $at = $reader.spaceAt($p + 9);
            $reader.here = $at;
            $o.offset = _read2($reader, state);
            $p = $reader.here;
            $last = 3;
            $p = $reader.nextAt($p);
            if ($p == 0) break loop;
            continue loop;
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.accountId = _read0($reader, state);
        case 1:
          $o.limit = _read1($reader, state);
        case 2:
          $o.offset = _read2($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.accountId, $o.limit, $o.offset);
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? accountId;
    accountId = state.integer($reader.integer(), path, 'accountId', _messages);

    return accountId;
  }

  static Object? _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? limit;
    limit = state.number($reader.number(), path, 'limit', _messages);

    return limit;
  }

  static Object? _read2(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? offset;
    offset = state.number($reader.number(), path, 'offset', _messages);

    return offset;
  }

  @pragma('vm:prefer-inline')
  static PageQuery? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? accountId,
    Object? limit,
    Object? offset,
  ) {
    const List<Object> path = <Object>[];
    if (offset == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x6e756f636361227b);
    writer.word(at + 8, 0x3a22644974);
    at += 13;
    writer.end(at);
    writer.integer(dto.accountId);
    at = writer.begin();
    writer.word(at, 0x2274696d696c222c);
    writer.word(at + 8, 0x3a);
    at += 9;
    writer.end(at);
    writer.value(dto.limit);
    at = writer.begin();
    writer.word(at, 0x74657366666f222c);
    writer.word(at + 8, 0x3a22);
    at += 10;
    writer.end(at);
    writer.value(dto.offset);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$PageQueryDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$PageQueryDto._limitKey);
  writer.value(dto.limit);
  writer.run(_$PageQueryDto._offsetKey);
  writer.value(dto.offset);
  writer.run(_$PageQueryDto._end);
}

/// The values of a [PageQuery] while its JSON is read.
final class _$PageQueryDraft {
  Object? accountId = undefined;
  Object? limit = undefined;
  Object? offset = undefined;
}

/// The checks, the converter and the JSON Schema of [HistoryQuery].
const DtoSchema<HistoryQuery> $HistoryQueryDto = _$HistoryQueryDto();

class _$HistoryQueryDto extends DtoSchema<HistoryQuery>
    implements JsonObjectWriter, JsonObjectReader {
  const _$HistoryQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['days']);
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
  HistoryQuery? readObject(JsonBodyReader $reader, DtoState state) {
    Object? days = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x203a227379616422) {
          $p += 8;
        } else if (($reader.wordAt($p) & 0xffffffffffffff) ==
            0x3a227379616422) {
          $p += 7;
        }
        if ($p != $key) {
          $reader.here = $p;
          days = _read0($reader, state);
          $p = $reader.here;
          $last = 1;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, days);
    }
    return _readRest($reader, state, $last, $p, days);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static HistoryQuery? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? days,
  ) {
    _$HistoryQueryDraft $o = _$HistoryQueryDraft()..days = days;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a227379616422) {
            int $at = $reader.spaceAt($p + 7);
            $reader.here = $at;
            $o.days = _read0($reader, state);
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
          $o.days = _read0($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.days);
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? days;
    days = state.number($reader.number(), path, 'days', _messages);

    return days;
  }

  @pragma('vm:prefer-inline')
  static HistoryQuery? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? days,
  ) {
    const List<Object> path = <Object>[];
    if (days == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a2273796164227b);
    at += 8;
    writer.end(at);
    writer.value(dto.days);
    at = writer.begin();
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$HistoryQueryDto._daysKey);
  writer.value(dto.days);
  writer.run(_$HistoryQueryDto._end);
}

/// The values of a [HistoryQuery] while its JSON is read.
final class _$HistoryQueryDraft {
  Object? days = undefined;
}

/// The checks, the converter and the JSON Schema of [TotalQuery].
const DtoSchema<TotalQuery> $TotalQueryDto = _$TotalQueryDto();

class _$TotalQueryDto extends DtoSchema<TotalQuery>
    implements JsonObjectWriter, JsonObjectReader {
  const _$TotalQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['currency']);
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
  TotalQuery? readObject(JsonBodyReader $reader, DtoState state) {
    Object? currency = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x636e657272756322 &&
            $reader.wordAt($p + 4) == 0x203a2279636e6572) {
          $p += 12;
        } else if ($reader.wordAt($p) == 0x636e657272756322 &&
            $reader.wordAt($p + 3) == 0x3a2279636e657272) {
          $p += 11;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            currency = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            currency = _read0($reader, state);
            $p = $reader.here;
          }
          $last = 1;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, currency);
    }
    return _readRest($reader, state, $last, $p, currency);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static TotalQuery? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? currency,
  ) {
    _$TotalQueryDraft $o = _$TotalQueryDraft()..currency = currency;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x636e657272756322 &&
              $reader.wordAt($p + 3) == 0x3a2279636e657272) {
            int $at = $reader.spaceAt($p + 11);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.currency = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 1;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.currency = _read0($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.currency);
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? currency;
    currency = state.string($reader.string(), path, 'currency', _messages);

    return currency;
  }

  @pragma('vm:prefer-inline')
  static TotalQuery? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? currency,
  ) {
    if (currency == null) $reader.giveUp();
    $reader.end();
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x6e6572727563227b);
    writer.word(at + 8, 0x223a227963);
    at += 13;
    at = writer.putText(at, dto.currency);
    writer.word(at, 0x7d22);
    at += 2;
    writer.end(at);
    return;
  }
  writer.run(_$TotalQueryDto._currencyKey);
  writer.string(dto.currency);
  writer.run(_$TotalQueryDto._end);
}

/// The values of a [TotalQuery] while its JSON is read.
final class _$TotalQueryDraft {
  Object? currency = undefined;
}

/// The checks, the converter and the JSON Schema of [FxQuery].
const DtoSchema<FxQuery> $FxQueryDto = _$FxQueryDto();

class _$FxQueryDto extends DtoSchema<FxQuery>
    implements JsonObjectWriter, JsonObjectReader {
  const _$FxQueryDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['base']);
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
  FxQuery? readObject(JsonBodyReader $reader, DtoState state) {
    Object? base = undefined;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.byteAt($p) == 0x2c) $reader.giveUp();
      {
        int $key = $p;
        if ($reader.wordAt($p) == 0x203a226573616222) {
          $p += 8;
        } else if (($reader.wordAt($p) & 0xffffffffffffff) ==
            0x3a226573616222) {
          $p += 7;
        }
        if ($p != $key) {
          if ($reader.byteAt($p) == 0x22 && $reader.byteAt($p + 1) != 0x22) {
            base = $reader.textAt($p + 1);
            $p = $reader.to;
          } else {
            $reader.here = $p;
            base = _read0($reader, state);
            $p = $reader.here;
          }
          $last = 1;
        }
      }
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, base);
    }
    return _readRest($reader, state, $last, $p, base);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static FxQuery? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    Object? base,
  ) {
    _$FxQueryDraft $o = _$FxQueryDraft()..base = base;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if (($reader.wordAt($p) & 0xffffffffffffff) == 0x3a226573616222) {
            int $at = $reader.spaceAt($p + 7);
            if ($reader.byteAt($at) == 0x22 &&
                $reader.byteAt($at + 1) != 0x22) {
              $o.base = $reader.textAt($at + 1);
              $p = $reader.to;
              $last = 1;
              $p = $reader.nextAt($p);
              if ($p == 0) break loop;
              continue loop;
            }
          }
      }
      int $key = $reader.otherKey($keys, $last, $p);
      switch ($key) {
        case 0:
          $o.base = _read0($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.base);
  }

  static Object? _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? base;
    base = state.string($reader.string(), path, 'base', _messages);

    return base;
  }

  @pragma('vm:prefer-inline')
  static FxQuery? _make(JsonBodyReader $reader, DtoState state, Object? base) {
    if (base == null) $reader.giveUp();
    $reader.end();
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x3a2265736162227b);
    writer.word(at + 8, 0x22);
    at += 9;
    at = writer.putText(at, dto.base);
    writer.word(at, 0x7d22);
    at += 2;
    writer.end(at);
    return;
  }
  writer.run(_$FxQueryDto._baseKey);
  writer.string(dto.base);
  writer.run(_$FxQueryDto._end);
}

/// The values of a [FxQuery] while its JSON is read.
final class _$FxQueryDraft {
  Object? base = undefined;
}

/// The checks, the converter and the JSON Schema of [AccountRef].
const DtoSchema<AccountRef> $AccountRefDto = _$AccountRefDto();

class _$AccountRefDto extends DtoSchema<AccountRef>
    implements JsonObjectWriter, JsonObjectReader {
  const _$AccountRefDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>['accountId']);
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
  AccountRef? readObject(JsonBodyReader $reader, DtoState state) {
    int? accountId;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x746e756f63636122 &&
          $reader.wordAt($p + 5) == 0x203a226449746e75) {
        $p += 13;
      } else if ($reader.wordAt($p) == 0x746e756f63636122 &&
          $reader.wordAt($p + 4) == 0x3a226449746e756f) {
        $p += 12;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          accountId = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          accountId = _read0($reader, state);
          $p = $reader.here;
        }
      }
      $last = 1;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, accountId);
    }
    return _readRest($reader, state, $last, $p, accountId);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static AccountRef? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    int? accountId,
  ) {
    _$AccountRefDraft $o = _$AccountRefDraft()..accountId = accountId;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x746e756f63636122 &&
              $reader.wordAt($p + 4) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.accountId = $value;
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
          $o.accountId = _read0($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.accountId);
  }

  static int _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? accountId;
    accountId = state.integer($reader.integer(), path, 'accountId', _messages);
    if (accountId == null || accountId is Undefined) $reader.giveUp();

    return accountId as int;
  }

  @pragma('vm:prefer-inline')
  static AccountRef? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? accountId,
  ) {
    const List<Object> path = <Object>[];
    if (accountId == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x6e756f636361227b);
    writer.word(at + 8, 0x3a22644974);
    at += 13;
    at = writer.putInt(at, dto.accountId);
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$AccountRefDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$AccountRefDto._end);
}

/// The values of a [AccountRef] while its JSON is read.
final class _$AccountRefDraft {
  int? accountId;
}

/// The checks, the converter and the JSON Schema of [AccountMemberRef].
const DtoSchema<AccountMemberRef> $AccountMemberRefDto =
    _$AccountMemberRefDto();

class _$AccountMemberRefDto extends DtoSchema<AccountMemberRef>
    implements JsonObjectWriter, JsonObjectReader {
  const _$AccountMemberRefDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'accountId',
    'memberId',
  ]);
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
  AccountMemberRef? readObject(JsonBodyReader $reader, DtoState state) {
    int? accountId;
    int? memberId;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x746e756f63636122 &&
          $reader.wordAt($p + 5) == 0x203a226449746e75) {
        $p += 13;
      } else if ($reader.wordAt($p) == 0x746e756f63636122 &&
          $reader.wordAt($p + 4) == 0x3a226449746e756f) {
        $p += 12;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          accountId = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          accountId = _read0($reader, state);
          $p = $reader.here;
        }
      }
      $last = 1;
      if ($reader.wordAt($p) == 0x7265626d656d222c &&
          $reader.wordAt($p + 4) == 0x3a2264497265626d) {
        $p += 12;
      } else if ($reader.wordAt($p) == 0x65626d656d22202c &&
          $reader.wordAt($p + 6) == 0x203a226449726562) {
        $p += 14;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          memberId = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          memberId = _read1($reader, state);
          $p = $reader.here;
        }
      }
      $last = 2;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, accountId, memberId);
    }
    return _readRest($reader, state, $last, $p, accountId, memberId);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static AccountMemberRef? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    int? accountId,
    int? memberId,
  ) {
    _$AccountMemberRefDraft $o = _$AccountMemberRefDraft()
      ..accountId = accountId
      ..memberId = memberId;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x746e756f63636122 &&
              $reader.wordAt($p + 4) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.accountId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x497265626d656d22 &&
              $reader.wordAt($p + 3) == 0x3a2264497265626d) {
            int $at = $reader.spaceAt($p + 11);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.memberId = $value;
                $p = $reader.to;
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
          $o.accountId = _read0($reader, state);
        case 1:
          $o.memberId = _read1($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.accountId, $o.memberId);
  }

  static int _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? accountId;
    accountId = state.integer($reader.integer(), path, 'accountId', _messages);
    if (accountId == null || accountId is Undefined) $reader.giveUp();

    return accountId as int;
  }

  static int _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? memberId;
    memberId = state.integer($reader.integer(), path, 'memberId', _messages);
    if (memberId == null || memberId is Undefined) $reader.giveUp();

    return memberId as int;
  }

  @pragma('vm:prefer-inline')
  static AccountMemberRef? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? accountId,
    Object? memberId,
  ) {
    const List<Object> path = <Object>[];
    if (accountId == null) $reader.giveUp();
    if (memberId == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x6e756f636361227b);
    writer.word(at + 8, 0x3a22644974);
    at += 13;
    at = writer.putInt(at, dto.accountId);
    writer.word(at, 0x7265626d656d222c);
    writer.word(at + 8, 0x3a226449);
    at += 12;
    at = writer.putInt(at, dto.memberId);
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$AccountMemberRefDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$AccountMemberRefDto._memberIdKey);
  writer.integer(dto.memberId);
  writer.run(_$AccountMemberRefDto._end);
}

/// The values of a [AccountMemberRef] while its JSON is read.
final class _$AccountMemberRefDraft {
  int? accountId;
  int? memberId;
}

/// The checks, the converter and the JSON Schema of [EntryRef].
const DtoSchema<EntryRef> $EntryRefDto = _$EntryRefDto();

class _$EntryRefDto extends DtoSchema<EntryRef>
    implements JsonObjectWriter, JsonObjectReader {
  const _$EntryRefDto();

  static const Map<String, String> _messages = <String, String>{};

  static final JsonKeys _jsonKeys = JsonKeys(const <String>[
    'accountId',
    'entryId',
  ]);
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
  EntryRef? readObject(JsonBodyReader $reader, DtoState state) {
    int? accountId;
    int? entryId;
    int $p = $reader.here;
    int $last = 0;
    inOrder:
    {
      if ($reader.wordAt($p) == 0x746e756f63636122 &&
          $reader.wordAt($p + 5) == 0x203a226449746e75) {
        $p += 13;
      } else if ($reader.wordAt($p) == 0x746e756f63636122 &&
          $reader.wordAt($p + 4) == 0x3a226449746e756f) {
        $p += 12;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          accountId = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          accountId = _read0($reader, state);
          $p = $reader.here;
        }
      }
      $last = 1;
      if ($reader.wordAt($p) == 0x497972746e65222c &&
          $reader.wordAt($p + 3) == 0x3a2264497972746e) {
        $p += 11;
      } else if ($reader.wordAt($p) == 0x7972746e6522202c &&
          $reader.wordAt($p + 5) == 0x203a226449797274) {
        $p += 13;
      } else {
        break inOrder;
      }
      {
        int $value = $reader.integerAt($p);
        if ($reader.to != 0) {
          entryId = $value;
          $p = $reader.to;
        } else {
          $reader.here = $p;
          entryId = _read1($reader, state);
          $p = $reader.here;
        }
      }
      $last = 2;
      if ($reader.byteAt($p) != 0x7d) break inOrder;
      $reader.here = $p + 1;
      return _make($reader, state, accountId, entryId);
    }
    return _readRest($reader, state, $last, $p, accountId, entryId);
  }

  /// Reads the other keys, in any order. [$last] is the index
  /// of the key before [$p] plus 1.
  static EntryRef? _readRest(
    JsonBodyReader $reader,
    DtoState state,
    int $last,
    int $p,
    int? accountId,
    int? entryId,
  ) {
    _$EntryRefDraft $o = _$EntryRefDraft()
      ..accountId = accountId
      ..entryId = entryId;
    JsonKeys $keys = _jsonKeys;
    $p = $last == 0 ? $reader.firstAt($p) : $reader.nextAt($p);
    loop:
    while ($p != 0) {
      switch ($keys.after($last)) {
        case 0:
          if ($reader.wordAt($p) == 0x746e756f63636122 &&
              $reader.wordAt($p + 4) == 0x3a226449746e756f) {
            int $at = $reader.spaceAt($p + 12);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.accountId = $value;
                $p = $reader.to;
                $last = 1;
                $p = $reader.nextAt($p);
                if ($p == 0) break loop;
                continue loop;
              }
            }
          }
        case 1:
          if ($reader.wordAt($p) == 0x64497972746e6522 &&
              $reader.wordAt($p + 2) == 0x3a2264497972746e) {
            int $at = $reader.spaceAt($p + 10);
            {
              int $value = $reader.integerAt($at);
              if ($reader.to != 0) {
                $o.entryId = $value;
                $p = $reader.to;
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
          $o.accountId = _read0($reader, state);
        case 1:
          $o.entryId = _read1($reader, state);
        default:
          $reader.skip();
      }
      if ($key >= 0) $last = $key + 1;
      $p = $reader.nextAt($reader.here);
    }
    return _make($reader, state, $o.accountId, $o.entryId);
  }

  static int _read0(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? accountId;
    accountId = state.integer($reader.integer(), path, 'accountId', _messages);
    if (accountId == null || accountId is Undefined) $reader.giveUp();

    return accountId as int;
  }

  static int _read1(JsonBodyReader $reader, DtoState state) {
    const List<Object> path = <Object>[];
    Object? entryId;
    entryId = state.integer($reader.integer(), path, 'entryId', _messages);
    if (entryId == null || entryId is Undefined) $reader.giveUp();

    return entryId as int;
  }

  @pragma('vm:prefer-inline')
  static EntryRef? _make(
    JsonBodyReader $reader,
    DtoState state,
    Object? accountId,
    Object? entryId,
  ) {
    const List<Object> path = <Object>[];
    if (accountId == null) $reader.giveUp();
    if (entryId == null) $reader.giveUp();
    $reader.end();
    int issuesBefore = state.issues.length;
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
  if (writer is JsonBlockWriter) {
    int at = writer.begin();
    writer.word(at, 0x6e756f636361227b);
    writer.word(at + 8, 0x3a22644974);
    at += 13;
    at = writer.putInt(at, dto.accountId);
    writer.word(at, 0x497972746e65222c);
    writer.word(at + 8, 0x3a2264);
    at += 11;
    at = writer.putInt(at, dto.entryId);
    writer.word(at, 0x7d);
    at += 1;
    writer.end(at);
    return;
  }
  writer.run(_$EntryRefDto._accountIdKey);
  writer.integer(dto.accountId);
  writer.run(_$EntryRefDto._entryIdKey);
  writer.integer(dto.entryId);
  writer.run(_$EntryRefDto._end);
}

/// The values of a [EntryRef] while its JSON is read.
final class _$EntryRefDraft {
  int? accountId;
  int? entryId;
}
