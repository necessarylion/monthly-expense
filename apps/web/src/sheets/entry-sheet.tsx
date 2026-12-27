import { ArrowDownIcon, ArrowUpIcon } from 'lucide-react'
import { useEffect, useRef, useState } from 'react'
import { ChipRail } from '@/components/app/chip-rail'
import { DatePicker } from '@/components/app/date-picker'
import { NumberPad } from '@/components/app/number-pad'
import { FullScreen, FullScreenSave } from '@/components/app/full-screen'
import { DeleteButton } from '@/components/ui/delete-button'
import { Textarea } from '@/components/ui/textarea'
import { toast } from '@/components/ui/toast'
import { useAmountInput } from '@/hooks/use-amount-input'
import { errorMessage } from '@/lib/errors'
import { currencySymbol, formatMoneyFromCents, todayIso } from '@/lib/format'
import { useT } from '@/lib/i18n'
import { tintBg } from '@/lib/overview'
import { centerPressedChip } from '@/lib/scroll'
import { cn } from '@/lib/utils'
import type { AccountEntry } from '@/lib/types'
import { useAccounts } from '@/stores/accounts'
import { AmountDisplay } from './expense-sheet'

type Mode = 'in' | 'out' | 'set'

const MODE_BUTTON = 'flex h-12 items-center justify-center gap-2 rounded-lg border text-base font-semibold transition-colors'

/**
 * Add money in or out, or "set balance" (its own button opens it: type the new
 * balance, the server books the difference). `accountId` preselects an account. With `entry` it
 * edits or deletes that entry: another wallet moves it there. The API edits the expense of an entry too; money in unlinks it from the expense.
 */
export function EntrySheet({
  open,
  accountId: presetAccountId,
  initialMode = 'in',
  entry,
  onClose,
}: {
  open: boolean
  accountId: number | null
  /** Open straight in this mode (e.g. 'set' for "Set balance"). */
  initialMode?: Mode
  /** The entry to edit; leave out to add a new one. */
  entry?: AccountEntry
  onClose(): void
}) {
  const t = useT()
  const accounts = useAccounts((s) => s.accounts)
  const input = useAmountInput()
  const [accountId, setAccountId] = useState<number | null>(null)
  const [mode, setMode] = useState<Mode>('in')
  const [date, setDate] = useState(todayIso())
  const [note, setNote] = useState('')
  const [submitting, setSubmitting] = useState(false)
  const [error, setError] = useState<string | null>(null)
  const chips = useRef<HTMLDivElement>(null)

  const account = accounts.find((a) => a.id === accountId) ?? null
  const currency = account?.currency ?? 'USD'

  useEffect(() => {
    if (!open) return
    setError(null)
    const id = presetAccountId ?? useAccounts.getState().accounts[0]?.id ?? null
    setAccountId(id)
    if (entry) {
      setMode(entry.amountCents >= 0 ? 'in' : 'out')
      input.set((Math.abs(entry.amountCents) / 100).toString(), true)
      setDate(entry.occurredOn)
      setNote(entry.note ?? '')
    } else {
      setMode(initialMode)
      if (initialMode === 'set') startFromBalance(id)
      else input.set('')
      setDate(todayIso())
      setNote('')
    }
    requestAnimationFrame(() => centerPressedChip(chips.current))
    // eslint-disable-next-line react-hooks/exhaustive-deps -- only on open
  }, [open, presetAccountId, initialMode, entry])

  /** Set balance starts from the current balance; the first key replaces it. */
  function startFromBalance(id: number | null) {
    const a = useAccounts.getState().accounts.find((x) => x.id === id)
    input.set(a ? (a.balanceCents / 100).toString() : '', true)
  }

  function chooseAccount(id: number) {
    setAccountId(id)
    if (mode === 'set') startFromBalance(id)
  }

  const n = Number(input.amount)
  const diff = account && input.amount !== '' && Number.isFinite(n) ? Math.round(n * 100) - account.balanceCents : null
  const valid =
    accountId !== null && !!date && (mode === 'set' ? diff !== null && diff !== 0 : Number.isFinite(n) && n > 0)

  async function submit() {
    if (!valid || submitting || accountId === null) return
    setSubmitting(true)
    setError(null)
    try {
      const store = useAccounts.getState()
      if (entry) {
        await store.updateEntry(entry.accountId, entry.id, {
          amount: mode === 'in' ? n : -n,
          occurredOn: date,
          note: note || null,
          toAccountId: accountId,
        })
        toast.success(t('toast.entryUpdated'))
        onClose()
        return
      }
      if (mode === 'set') {
        await store.adjustBalance(accountId, {
          balance: n,
          occurredOn: date,
          note: note || t('accounts.balanceAdjustment'),
        })
      } else {
        const amount = mode === 'in' ? n : -n
        await store.addEntry(accountId, { amount, occurredOn: date, note: note || undefined })
      }
      toast.success(t('toast.entryAdded'))
      onClose()
    } catch (e) {
      setError(errorMessage(e, t('accounts.failedToRecord')))
    } finally {
      setSubmitting(false)
    }
  }

  function remove() {
    if (!entry) return
    // Close first; the list reloads behind the screen.
    onClose()
    useAccounts
      .getState()
      .deleteEntry(entry.accountId, entry.id)
      .then(() => toast.success(t('toast.entryDeleted')))
      .catch((e) => toast.error(errorMessage(e, t('common.delete'))))
  }

  return (
    <FullScreen
      open={open}
      onClose={onClose}
      title={entry ? t('accounts.editTransaction') : t('accounts.addTransaction')}
      top={
        <div className="flex items-center gap-2">
          <div className="min-w-0 flex-1">
            <DatePicker value={date} onChange={setDate} />
          </div>
          {entry && <DeleteButton onConfirm={remove} className="shrink-0" />}
        </div>
      }
      fields={
        <>
          {mode !== 'set' && (
            <div role="group" aria-label={t('accounts.entryType')} className="grid grid-cols-2 gap-2">
              <button
                type="button"
                aria-pressed={mode === 'in'}
                onClick={() => setMode('in')}
                className={cn(MODE_BUTTON, mode === 'in' ? 'border-success bg-success/15 text-success' : 'border-input text-muted-foreground')}
              >
                <ArrowDownIcon className="size-5" />
                {t('accounts.money_in')}
              </button>
              <button
                type="button"
                aria-pressed={mode === 'out'}
                onClick={() => setMode('out')}
                className={cn(MODE_BUTTON, mode === 'out' ? 'border-destructive bg-destructive/15 text-destructive' : 'border-input text-muted-foreground')}
              >
                <ArrowUpIcon className="size-5" />
                {t('accounts.money_out')}
              </button>
            </div>
          )}
          <ChipRail
            ref={chips}
            role="group"
            aria-label={t('accounts.account')}
            className="grid auto-cols-max grid-flow-col gap-2"
          >
            {accounts.map((a) => {
              const active = accountId === a.id
              return (
                <button
                  key={a.id}
                  type="button"
                  aria-pressed={active}
                  onClick={() => chooseAccount(a.id)}
                  className={cn(
                    'flex h-11 items-center gap-2 rounded-lg border pr-4 pl-3 text-[15px] transition-colors',
                    active ? 'font-semibold' : 'bg-background'
                  )}
                  style={active ? { background: tintBg(a.color, 14), borderColor: a.color } : undefined}
                >
                  <span className="size-2.5 rounded-full" style={{ background: a.color }} />
                  <span className="max-w-32 truncate">{a.name}</span>
                </button>
              )
            })}
          </ChipRail>

          <Textarea
            value={note}
            maxLength={500}
            onChange={(e) => setNote(e.target.value)}
            rows={1}
            // Enter saves. It does not add a new line.
            onKeyDown={(e) => {
              if (e.key !== 'Enter') return
              e.preventDefault()
              void submit()
            }}
            aria-label={t('expenseModal.note')}
            placeholder={t('expenseModal.notePlaceholder')}
            className="field-sizing-fixed h-11 min-h-0 shrink-0 resize-none text-base sm:text-sm"
          />
        </>
      }
      footer={
        <FullScreenSave
          label={submitting ? t('common.saving') : entry ? t('common.save') : mode === 'set' ? t('accounts.setBalance') : t('accounts.record')}
          disabled={!valid || submitting}
          onClick={() => void submit()}
        />
      }
    >
      <div className="my-auto flex shrink-0 flex-col items-center pb-2">
        <AmountDisplay
          symbol={currencySymbol(currency)}
          display={input.display}
          sizeClass={input.sizeClass}
          dim={!input.amount || input.replaceOnType}
          sign={
            mode === 'set'
              ? undefined
              : mode === 'in'
                ? { text: '+', className: 'text-success' }
                : { text: '−', className: 'text-destructive' }
          }
        />
        {mode === 'set' && account && (
          <p className="text-sm text-muted-foreground tabular-nums">
            {t('accounts.currentBalance')} {formatMoneyFromCents(account.balanceCents, currency, true)}
            {diff !== null && (
              <>
                {' → '}
                <span className={cn('font-semibold', diff === 0 ? '' : diff > 0 ? 'text-success' : 'text-destructive')}>
                  {diff === 0
                    ? t('accounts.sameBalance')
                    : `${diff > 0 ? '+' : '−'}${formatMoneyFromCents(Math.abs(diff), currency, true)}`}
                </span>
              </>
            )}
          </p>
        )}
        {entry?.expenseId && mode === 'in' && (
          <p role="status" className="px-5 text-center text-sm text-muted-foreground">
            {t('accounts.unlinksExpense')}
          </p>
        )}
        {error && (
          <p role="alert" className="px-5 text-center text-sm text-destructive">
            {error}
          </p>
        )}
      </div>

      {open && (
        <NumberPad
          flat
          onKey={(k) => {
            setError(null)
            input.press(k)
          }}
          onEnter={() => void submit()}
          onEscape={onClose}
        />
      )}
    </FullScreen>
  )
}
