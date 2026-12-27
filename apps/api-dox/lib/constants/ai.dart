/// Claude (Anthropic Messages API). Picks expense categories and cleans up
/// the quick-add list.
const String claudeMessagesUrl = 'https://api.anthropic.com/v1/messages';
const String claudeApiVersion = '2026-10-21';

/// A declined request runs again on the model Anthropic picks.
const String claudeFallbackBeta = 'server-side-fallback-2026-07-01';

/// Claude must answer in this time. Home waits for it.
const Duration claudeTimeout = Duration(seconds: 20);

/// After Claude fails, show the plain list for this long before we ask again.
const Duration claudeRetryAfter = Duration(minutes: 5);

/// How many of the month's biggest expenses Claude sees.
const int insightTopExpenses = 8;

/// At most this many tips on the "Explain my month" screen.
const int insightMaxTips = 3;

const String insightSystemPrompt = '''
You explain one month of spending to the person who logged it. You get the
month's numbers as JSON. The app shows the numbers itself (the total, the
budget, the top categories, the biggest expenses), so you write only the
words.

- summary: one or two short sentences on how the month went: what stands
  out, and how it sits against the budget when there is one.
- tips: one or two short, kind tips that fit these numbers. No lecture.

Amounts are in the group's currency; write them with the currency code,
with thousands separators and no decimals unless the amount has cents
("2,643 THB"). Percentages are worked out for you: use them as they are.
Use plain, simple words. Do not invent numbers: use only the data you get.
Write all text in the language you are told.''';

/// The JSON schema of Claude's "Explain my month" answer.
const Map<String, Object?> insightSchema = <String, Object?>{
  'type': 'object',
  'properties': <String, Object?>{
    'summary': <String, Object?>{'type': 'string'},
    'tips': <String, Object?>{
      'type': 'array',
      'items': <String, Object?>{'type': 'string'},
    },
  },
  'required': <String>['summary', 'tips'],
  'additionalProperties': false,
};

/// Smart add: what an item is. An expense belongs to the group; the other
/// two are plain wallet entries.
const String smartAddExpense = 'expense';
const String smartAddMoneyIn = 'money_in';
const String smartAddMoneyOut = 'money_out';

/// Smart add: at most this many items from one text.
const int smartAddMaxItems = 10;

const String smartAddSystemPrompt = '''
You read a short text where a person lists what they spent, or money that
came into or left a wallet, like "lunch 5000, taxi 3000, salary 1000000".
Split it into items.

- kind: decide it for each item, in this order.
  1. The text names something they bought or paid for (food, a ride, a bill, a
     fee, a shop or brand that is not a wallet): "expense". A wallet named next
     to it is only how they paid: "KBank coffee 60", "ကော်ဖီ 60 KBank နဲ့".
  2. Money left a wallet but nothing was bought (a withdrawal, money sent or
     lent, "ထုတ်တယ်", "လွှဲတယ်", "ထွက်", "out"): "money_out".
  3. A wallet got money (salary, a gift, a refund, a deposit, "ဝင်တယ်",
     "ရတယ်", "ထည့်တယ်", "in"): "money_in".
  4. Only a wallet from the list and an amount, nothing else ("KBank 1000",
     "ကေဘဏ် ၁၀၀၀"): "money_in". This is never an expense.
  5. Anything else: "expense".
- note: what the money was for, short, in the person's own words and language.
  When the text has only a wallet and an amount, the wallet's name.
- amount: the number as written, always positive. No currency conversion. 5k
  means 5000. Burmese number words: ရာ 100, ထောင် 1000, သောင်း 10000,
  သိန်း 100000, သန်း 1000000. So "သုံးထောင့်ငါးရာ" is 3500, "နှစ်သောင်း" is
  20000, "ဆယ်သိန်း" and "သိန်း ၁၀" are 1000000.
- walletId: the id of the wallet the text names (from the list you get),
  else null.
- categoryId: null unless kind is "expense". The id of the category the
  expense belongs to (from the list you get). Match by meaning: the names may be in another language than the
  text. When nothing fits well, pick the one that means "other" if there is
  one, else null.
Leave out anything that has no amount.

The text is written by people in Myanmar: in English, in Burmese (Myanmar
script, Unicode or Zawgyi), in Burmese written with Latin letters, or a mix
(for example "Grab ကား 3000", "ထမင်း 5000"). A note can be just a shop or
brand name.

The text may come from speech recognition. Words may be misspelled or split,
and a wallet name may be written by its sound ("ကေဘဏ်" is "KBank"). Match
wallet names by sound, and fix clear mistakes in the note.
One spoken number may come in parts: "100 and 20" is one amount, 120.

Speech recognition writes the shop 7-Eleven as digits and joins them to the
price after it. Take the shop's digits off the amount; the note is "7-Eleven":
- "7", "seven" or "ဆဲဗင်း" and then a number that starts with 11: the 11 is the
  shop. "Seven 113000", "7 113000" and "7-113000" are 7-Eleven 3000.
- "711" or "7 11" at the start of the number: "7113000", "711 3000" and
  "7 11 3000" are 7-Eleven 3000.
- A number that starts with 7 and has no word for what was bought and no
  wallet: the 11 is lost. "73000 baht" is 7-Eleven 3000, "7120 ဘတ်" is
  7-Eleven 120. But "7000", "700" and "70" are just amounts: leave them.
With a word for what was bought, or a wallet, a number that starts with 7 is a
normal amount: "lunch 73000" is 73000, "SCB 7300" is 7300.''';

/// The JSON schema of Claude's smart add answer.
const Map<String, Object?> smartAddSchema = <String, Object?>{
  'type': 'object',
  'properties': <String, Object?>{
    'items': <String, Object?>{
      'type': 'array',
      'items': <String, Object?>{
        'type': 'object',
        'properties': <String, Object?>{
          'kind': <String, Object?>{
            'type': 'string',
            'enum': <String>[
              smartAddExpense,
              smartAddMoneyIn,
              smartAddMoneyOut,
            ],
          },
          'note': <String, Object?>{'type': 'string'},
          'amount': <String, Object?>{'type': 'number'},
          'walletId': <String, Object?>{
            'type': <String>['integer', 'null'],
          },
          'categoryId': <String, Object?>{
            'type': <String>['integer', 'null'],
          },
        },
        'required': <String>[
          'kind',
          'note',
          'amount',
          'walletId',
          'categoryId',
        ],
        'additionalProperties': false,
      },
    },
  },
  'required': <String>['items'],
  'additionalProperties': false,
};
