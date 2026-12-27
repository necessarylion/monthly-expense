import { MicIcon, WandSparklesIcon } from 'lucide-react'
import { useEffect, useRef, useState, type Dispatch, type FormEvent, type KeyboardEvent, type PointerEvent, type ReactNode, type SetStateAction } from 'react'
import { Sheet } from '@/components/app/sheet'
import { Button } from '@/components/ui/button'
import { Input } from '@/components/ui/input'
import { Label } from '@/components/ui/label'
import { Textarea } from '@/components/ui/textarea'
import { toast } from '@/components/ui/toast'
import { api } from '@/lib/api'
import { errorMessage } from '@/lib/errors'
import { formatMoney, todayIso } from '@/lib/format'
import { useT } from '@/lib/i18n'
import { cn } from '@/lib/utils'
import { VoiceInput } from '@/lib/voice'
import { useAccounts } from '@/stores/accounts'
import { useExpenses } from '@/stores/expenses'
import { useGroups } from '@/stores/groups'

/**
 * Smart add: type "lunch 5000, salary 100000", or hold the microphone and say
 * it. The answer is a list of items with their category and wallet
 * (`POST /smart-add`); tap Save on each. Save is a normal `POST /expenses`, or
 * a wallet entry for money in or out. Edit opens a small form that changes the
 * row before it is saved.
 */
export function SmartAddButton() {
  const t = useT()
  const [open, setOpen] = useState(false)
  const [text, setText] = useState('')
  const [rows, setRows] = useState<Row[] | null>(null)
  const [reading, setReading] = useState(false)
  /** Goes up on close, so an answer that comes later is dropped. */
  const visit = useRef(0)

  async function read() {
    if (!text.trim() || reading) return
    const now = visit.current
    setReading(true)
    try {
      const items = await readItems(text)
      if (visit.current === now) setRows(items)
    } catch (err) {
      if (visit.current === now) toast.error(errorMessage(err, t('smartAdd.failed')))
    } finally {
      if (visit.current === now) setReading(false)
    }
  }

  function close() {
    visit.current++
    setReading(false)
    setOpen(false)
    setText('')
    setRows(null)
  }

  return (
    <>
      <Button variant="outline" size="sm" className="rounded-lg" onClick={() => setOpen(true)}>
        <WandSparklesIcon />
        {t('smartAdd.open')}
      </Button>
      <ItemsSheet open={open} onClose={close} rows={rows} setRows={setRows}>
        <Textarea
          value={text}
          onChange={(e) => setText(e.target.value)}
          // Enter reads the text ("go" on a phone keyboard), Shift+Enter adds a line.
          enterKeyHint="go"
          onKeyDown={(e) => {
            if (e.key !== 'Enter' || e.shiftKey || e.nativeEvent.isComposing) return
            e.preventDefault()
            void read()
          }}
          placeholder={t('smartAdd.placeholder')}
          maxLength={MAX_TEXT}
          rows={3}
          className="field-sizing-fixed resize-none"
          autoFocus
        />
        <p role="status" className="text-xs text-muted-foreground">
          {t(reading ? 'smartAdd.reading' : 'smartAdd.enterHint')}
        </p>
      </ItemsSheet>
    </>
  )
}

/** The API takes 500 characters; a minute of speech is about that. */
const MAX_TEXT = 500
const MAX_SPEECH_MS = 60_000
/** People let go on the last word: listen a moment longer. */
const TAIL_MS = 300
/** Bars of the sound wave: one for each 40 ms of sound. */
const WAVE_BARS = 24

/** `held`: the finger is down. `working`: from the release to the answer. */
type SpeakState = 'idle' | 'held' | 'working'

/**
 * The floating microphone above the tab bar: hold to talk, let go to finish.
 * Speech becomes text on the device (`lib/voice.ts`). The text is not shown,
 * only the items that were found.
 */
export function SpeakButton() {
  const t = useT()
  const [state, setState] = useState<SpeakState>('idle')
  /** The model download, 0 to 1. */
  const [progress, setProgress] = useState(0)
  const [open, setOpen] = useState(false)
  const [rows, setRows] = useState<Row[] | null>(null)
  const input = useRef<VoiceInput | null>(null)
  const wave = useRef<HTMLSpanElement>(null)
  const glow = useRef<HTMLSpanElement>(null)
  const holding = useRef(false)
  /** The microphone opening. True when it was open before the finger went up. */
  const opening = useRef<Promise<boolean> | null>(null)

  function hold() {
    if (state !== 'idle' || holding.current) return
    holding.current = true
    setProgress(0)
    setState('held')
    // The items show the wallet names: have them by the time the answer comes.
    if (!useAccounts.getState().loaded) void useAccounts.getState().load().catch(() => {})
    const current = (input.current ??= new VoiceInput())
    opening.current = current.start(setProgress, showLevel).then(() => holding.current)
    // `release` reports the failure; one that comes sooner ends the hold.
    opening.current.catch(() => void release())
  }

  /** Moves the wave one bar to the left. Straight to the DOM: 25 renders a second would be a waste. */
  function showLevel(level: number) {
    const bars = [...(wave.current?.children ?? [])] as HTMLElement[]
    bars.forEach((bar, i) => {
      bar.style.scale = i < bars.length - 1 ? bars[i + 1].style.scale : `1 ${Math.max(0.12, level)}`
    })
    if (glow.current) glow.current.style.scale = String(1 + level * 0.4)
  }

  async function release() {
    const current = input.current
    if (!holding.current || !current) return
    holding.current = false
    setState('working')
    try {
      const heard = await opening.current
      if (heard) await new Promise((resolve) => setTimeout(resolve, TAIL_MS))
      const said = await current.stop()
      if (input.current !== current) return
      // A short tap, or the browser asked for the microphone meanwhile.
      if (!heard) toast.info(t('smartAdd.holdHint'))
      else if (!said) toast.error(t('smartAdd.heardNothing'))
      else await show(said, current)
    } catch (err) {
      current.dispose()
      // Left the screen meanwhile: nothing to say.
      if (input.current !== current) return
      input.current = null
      const denied = err instanceof DOMException && err.name === 'NotAllowedError'
      toast.error(t(denied ? 'smartAdd.micDenied' : 'smartAdd.voiceFailed'))
    }
    setState('idle')
  }

  async function show(said: string, current: VoiceInput) {
    try {
      const items = await readItems(said.slice(0, MAX_TEXT))
      if (input.current !== current) return
      if (items.length === 0) return void toast.error(t('smartAdd.nothing'))
      setRows(items)
      setOpen(true)
    } catch (err) {
      if (input.current === current) toast.error(errorMessage(err, t('smartAdd.failed')))
    }
  }

  // Stop by itself after a minute, or when the app goes to the background.
  useEffect(() => {
    if (state !== 'held') return
    const timer = setTimeout(() => void release(), MAX_SPEECH_MS)
    const onHide = () => document.hidden && void release()
    document.addEventListener('visibilitychange', onHide)
    return () => {
      clearTimeout(timer)
      document.removeEventListener('visibilitychange', onHide)
    }
    // eslint-disable-next-line react-hooks/exhaustive-deps -- only when a hold starts or ends
  }, [state])

  // Leaving the screen turns the microphone off and frees the model's memory.
  useEffect(
    () => () => {
      input.current?.dispose()
      input.current = null
    },
    []
  )

  const held = state === 'held'
  const downloading = progress > 0 && progress < 1
  const status = held ? t('smartAdd.listening') : downloading ? t('smartAdd.downloading', { n: Math.round(progress * 100) }) : t('smartAdd.reading')

  return (
    <>
      <div className="absolute right-4 bottom-[calc(5.25rem+env(safe-area-inset-bottom))] z-30 flex items-center gap-5 select-none lg:right-8 lg:bottom-8">
        <span role="status">
          {state !== 'idle' && (
            <span className="flex h-9 items-center rounded-full border bg-popover px-3.5 text-sm font-medium text-popover-foreground shadow-lg">
              <span className={cn(held && 'sr-only')}>{status}</span>
              {held && (
                <span ref={wave} aria-hidden className="flex h-6 items-center gap-0.5">
                  {Array.from({ length: WAVE_BARS }, (_, i) => (
                    <span key={i} className="h-full w-[3px] rounded-full bg-red-600" style={{ scale: '1 0.12' }} />
                  ))}
                </span>
              )}
            </span>
          )}
        </span>
        <button
          type="button"
          aria-label={t('smartAdd.holdHint')}
          disabled={state === 'working'}
          onPointerDown={(e: PointerEvent<HTMLButtonElement>) => {
            if (e.button !== 0) return
            // The finger may slide off the button and still be holding.
            e.currentTarget.setPointerCapture(e.pointerId)
            hold()
          }}
          onPointerUp={() => void release()}
          onPointerCancel={() => void release()}
          onKeyDown={(e: KeyboardEvent) => {
            if (e.key === ' ' && !e.repeat) hold()
          }}
          onKeyUp={(e: KeyboardEvent) => {
            if (e.key === ' ') void release()
          }}
          onBlur={() => void release()}
          // A long press must not open the phone's own menu.
          onContextMenu={(e) => e.preventDefault()}
          className={cn(
            'relative flex size-14 touch-none items-center justify-center rounded-full shadow-lg transition outline-none select-none [-webkit-touch-callout:none] focus-visible:ring-3 focus-visible:ring-ring/50',
            held ? 'scale-125 bg-red-600 text-white' : 'bg-primary text-primary-foreground',
            state === 'working' && 'animate-pulse'
          )}
        >
          {held && <span ref={glow} aria-hidden className="absolute inset-0 -z-10 rounded-full bg-red-600/35 transition-[scale] duration-100 motion-reduce:hidden" />}
          <MicIcon className="size-6" />
        </button>
      </div>
      <ItemsSheet open={open} onClose={() => setOpen(false)} rows={rows} setRows={setRows} />
    </>
  )
}

type Kind = 'expense' | 'money_in' | 'money_out'

/** One read item. The amount is positive for every kind. The form does not change the date. */
interface EditItem {
  kind: Kind
  note: string
  occurredOn: string
  amount: number
  accountId: number | null
  categoryId: number | null
}

interface Row extends EditItem {
  state?: 'saving' | 'saved'
}

/** Text to items (Claude, on the server). Nothing is saved. */
async function readItems(text: string): Promise<EditItem[]> {
  const { data } = await api.post<{ data: { items: EditItem[] } }>('/smart-add', { text, today: todayIso() })
  // An API from before `kind` sends expenses only. Without this they would save as money out.
  return data.data.items.map((item) => ({ ...item, kind: item.kind ?? 'expense' }))
}

/** The items to check and save. `children` go above them. */
function ItemsSheet({ open, onClose, rows, setRows, children }: {
  open: boolean
  onClose(): void
  rows: Row[] | null
  setRows: Dispatch<SetStateAction<Row[] | null>>
  children?: ReactNode
}) {
  const t = useT()
  const [editing, setEditing] = useState<number | null>(null)
  const categories = useExpenses((s) => s.categories)
  const accounts = useAccounts((s) => s.accounts)
  const currency = useGroups((s) => s.groups.find((g) => g.id === s.activeId)?.currency ?? 'USD')

  // The rows show the wallet and its currency, and Home does not load wallets.
  useEffect(() => {
    if (open && !useAccounts.getState().loaded) void useAccounts.getState().load().catch(() => {})
  }, [open])

  function patch(index: number, change: Partial<Row>) {
    setRows((old) => old && old.map((row, i) => (i === index ? { ...row, ...change } : row)))
  }

  async function save(index: number, row: Row) {
    if (row.state || !canSave(row)) return
    patch(index, { state: 'saving' })
    try {
      if (row.kind === 'expense') {
        await useExpenses.getState().addExpense({
          note: row.note,
          amount: row.amount,
          occurredOn: row.occurredOn,
          accountId: row.accountId,
          categoryId: row.categoryId ?? undefined,
        })
      } else if (row.accountId !== null) {
        await useAccounts.getState().addEntry(row.accountId, {
          note: row.note,
          amount: row.kind === 'money_in' ? row.amount : -row.amount,
          occurredOn: row.occurredOn,
        })
      }
      patch(index, { state: 'saved' })
    } catch (err) {
      patch(index, { state: undefined })
      toast.error(errorMessage(err, t('expenseModal.failedToSave')))
    }
  }

  function close() {
    setEditing(null)
    onClose()
  }

  const edited = editing === null ? undefined : rows?.[editing]

  return (
    <Sheet docked open={open} onClose={close} title={t('smartAdd.title')} view={edited ? 'edit' : rows ? 'cards' : 'form'}>
      {/* pt-1: room for the focus ring; the sheet body clips what sits outside it. */}
      <div className="flex flex-col gap-3 pt-1">
        {edited ? (
          <EditForm
            item={edited}
            onDone={(item) => {
              if (item && editing !== null) patch(editing, item)
              setEditing(null)
            }}
          />
        ) : (
          <>
            {children}
            {rows?.length === 0 && <p className="py-2 text-sm text-muted-foreground">{t('smartAdd.nothing')}</p>}
            {rows && rows.length > 0 && (
              <ul className="flex flex-col divide-y divide-border rounded-xl border border-border bg-card px-3.5 text-[15px]">
                {rows.map((row, i) => {
                  const category = categories.find((c) => c.id === row.categoryId)
                  const account = accounts.find((a) => a.id === row.accountId)
                  const wallet = account?.name ?? t('smartAdd.noWallet')
                  const isExpense = row.kind === 'expense'
                  const label = isExpense ? category?.name : t(row.kind === 'money_in' ? 'smartAdd.moneyIn' : 'smartAdd.moneyOut')
                  // An expense is in the group's currency, wallet money in the wallet's.
                  const amount = formatMoney(row.amount, isExpense ? currency : (account?.currency ?? currency), !Number.isInteger(row.amount))
                  return (
                    <li key={i} className="flex items-center gap-2 py-3">
                      <span className="flex min-w-0 flex-1 flex-col">
                        <span className="truncate">{row.note}</span>
                        <span className="text-xs text-muted-foreground">{label ? `${label} · ${wallet}` : wallet}</span>
                      </span>
                      <span className={cn('shrink-0 font-semibold tabular-nums', row.kind === 'money_in' && 'text-success')}>
                        {row.kind === 'money_in' ? '+' : row.kind === 'money_out' ? '−' : ''}
                        {amount}
                      </span>
                      {row.state === 'saved' ? (
                        <span className="shrink-0 px-2 text-xs text-muted-foreground">✓ {t('smartAdd.saved')}</span>
                      ) : (
                        <>
                          <Button variant="ghost" size="sm" disabled={row.state === 'saving'} onClick={() => setEditing(i)}>
                            {t('smartAdd.edit')}
                          </Button>
                          <Button size="sm" disabled={row.state === 'saving' || !canSave(row)} onClick={() => void save(i, row)}>
                            {t('common.save')}
                          </Button>
                        </>
                      )}
                    </li>
                  )
                })}
              </ul>
            )}
          </>
        )}
      </div>
    </Sheet>
  )
}

/** Wallet money needs a wallet. An expense can go without. */
function canSave(item: EditItem): boolean {
  return item.kind === 'expense' || item.accountId !== null
}

const selectClass =
  'h-10 w-full rounded-lg border border-input bg-transparent px-2.5 text-base outline-none focus-visible:border-ring focus-visible:ring-3 focus-visible:ring-ring/50 md:text-sm dark:bg-input/30'

function EditForm({ item, onDone }: { item: EditItem; onDone(item: EditItem | null): void }) {
  const t = useT()
  const categories = useExpenses((s) => s.categories)
  const accounts = useAccounts((s) => s.accounts)
  const [kind, setKind] = useState(item.kind)
  const [note, setNote] = useState(item.note)
  const [amount, setAmount] = useState(String(item.amount))
  const [categoryId, setCategoryId] = useState(item.categoryId)
  const [accountId, setAccountId] = useState(item.accountId)

  // The limits of POST /expenses.
  const n = Math.round(Number(amount) * 100) / 100
  const edited: EditItem = { ...item, kind, note: note.trim(), amount: n, accountId, categoryId: kind === 'expense' ? categoryId : null }
  const valid = edited.note.length > 0 && n >= 0.01 && n <= 10_000_000 && canSave(edited)

  function submit(e: FormEvent) {
    e.preventDefault()
    if (valid) onDone(edited)
  }

  return (
    <form onSubmit={submit} className="flex flex-col gap-3">
      <Field label={t('accounts.entryType')}>
        <select value={kind} onChange={(e) => setKind(e.target.value as Kind)} className={selectClass}>
          <option value="expense">{t('smartAdd.expense')}</option>
          <option value="money_in">{t('smartAdd.moneyIn')}</option>
          <option value="money_out">{t('smartAdd.moneyOut')}</option>
        </select>
      </Field>
      <Field label={t('expenseModal.note')}>
        <Input value={note} maxLength={500} onChange={(e) => setNote(e.target.value)} className="h-10" autoFocus />
      </Field>
      <Field label={t('expenseModal.amount')}>
        <Input
          type="number"
          inputMode="decimal"
          step="0.01"
          min="0.01"
          value={amount}
          onChange={(e) => setAmount(e.target.value)}
          className="h-10"
        />
      </Field>
      {kind === 'expense' && (
        <Field label={t('expenseModal.category')}>
          <select
            value={categoryId ?? ''}
            onChange={(e) => setCategoryId(e.target.value ? Number(e.target.value) : null)}
            className={selectClass}
          >
            <option value="">{t('smartAdd.autoCategory')}</option>
            {categories.map((c) => (
              <option key={c.id} value={c.id}>
                {c.name}
              </option>
            ))}
          </select>
        </Field>
      )}
      <Field label={t('accounts.account')}>
        <select
          value={accountId ?? ''}
          onChange={(e) => setAccountId(e.target.value ? Number(e.target.value) : null)}
          className={selectClass}
        >
          {(kind === 'expense' || accountId === null) && <option value="">{t('smartAdd.noWallet')}</option>}
          {accounts.map((a) => (
            <option key={a.id} value={a.id}>
              {a.name}
            </option>
          ))}
        </select>
      </Field>
      <div className="flex gap-2 pt-1">
        <Button type="button" variant="secondary" className="flex-1" onClick={() => onDone(null)}>
          {t('common.cancel')}
        </Button>
        <Button type="submit" className="flex-1" disabled={!valid}>
          {t('smartAdd.done')}
        </Button>
      </div>
    </form>
  )
}

function Field({ label, children }: { label: string; children: ReactNode }) {
  return (
    <Label className="flex flex-col items-stretch gap-1.5">
      <span className="text-sm text-muted-foreground">{label}</span>
      {children}
    </Label>
  )
}
