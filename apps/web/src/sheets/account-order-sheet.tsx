import { ArrowDownIcon, ArrowUpIcon } from 'lucide-react'
import { motion, useReducedMotion } from 'motion/react'
import { useEffect, useState } from 'react'
import { Sheet } from '@/components/app/sheet'
import { Button } from '@/components/ui/button'
import { toast } from '@/components/ui/toast'
import { errorMessage } from '@/lib/errors'
import { useT } from '@/lib/i18n'
import type { Account } from '@/lib/types'
import { useAccounts } from '@/stores/accounts'

/**
 * Put the wallets in your own order. Buttons, not drag: a drag inside a
 * drawer also pulls the drawer, and buttons work with a keyboard.
 */
export function AccountOrderSheet({ open, onClose }: { open: boolean; onClose(): void }) {
  const t = useT()
  const reduceMotion = useReducedMotion()
  const [list, setList] = useState<Account[]>([])
  const [submitting, setSubmitting] = useState(false)
  const [error, setError] = useState<string | null>(null)

  useEffect(() => {
    if (!open) return
    setError(null)
    setList(useAccounts.getState().accounts)
  }, [open])

  function move(index: number, by: 1 | -1) {
    const next = [...list]
    const [row] = next.splice(index, 1)
    next.splice(index + by, 0, row)
    setList(next)
  }

  async function submit() {
    if (submitting) return
    setSubmitting(true)
    setError(null)
    try {
      await useAccounts.getState().setOrder(list.map((a) => a.id))
      toast.success(t('accounts.orderSaved'))
      onClose()
    } catch (e) {
      setError(errorMessage(e, t('accounts.failedToSaveOrder')))
    } finally {
      setSubmitting(false)
    }
  }

  return (
    <Sheet
      open={open}
      onClose={onClose}
      title={t('accounts.sortTitle')}
      footer={
        <Button size="lg" className="h-12 w-full rounded-lg text-base" disabled={submitting} onClick={() => void submit()}>
          {submitting ? t('common.saving') : t('common.save')}
        </Button>
      }
    >
      <ul className="flex flex-col">
        {list.map((a, i) => (
          <motion.li key={a.id} layout={reduceMotion ? false : 'position'} transition={{ duration: 0.2 }} className="flex min-h-12 items-center gap-3">
            <span className="size-2.5 shrink-0 rounded-full" style={{ background: a.color }} />
            <span className="min-w-0 flex-1 truncate text-[15px] font-medium">{a.name}</span>
            <Button variant="ghost" size="icon" className="size-10" disabled={i === 0} aria-label={t('accounts.moveUp', { name: a.name })} onClick={() => move(i, -1)}>
              <ArrowUpIcon />
            </Button>
            <Button variant="ghost" size="icon" className="size-10" disabled={i === list.length - 1} aria-label={t('accounts.moveDown', { name: a.name })} onClick={() => move(i, 1)}>
              <ArrowDownIcon />
            </Button>
          </motion.li>
        ))}
      </ul>
      {error && (
        <p role="alert" className="text-sm text-destructive">
          {error}
        </p>
      )}
    </Sheet>
  )
}
