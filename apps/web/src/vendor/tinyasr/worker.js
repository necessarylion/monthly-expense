// SPDX-License-Identifier: GPL-3.0-or-later
// Runs tinyasr (WebAssembly, one thread) in a Web Worker. Adapted from the demo page of
// https://github.com/dkaraush/tinyasr (web/index.html). See README.md in this folder.
//
// In:  {type: 'load', wasm, vad, model} (ArrayBuffers, unpacked), {type: 'start', lang},
//      {type: 'audio', pcm} (Float32Array, 16 kHz mono), {type: 'stop'}
// Out: {type: 'ready'}, {type: 'text', text, final}, {type: 'error', text}
let lib
let models = 0
let session = 0
let committed = []

const bytes = () => new Uint8Array(lib.memory.buffer)

function readString(p) {
  if (!p) return ''
  const all = bytes()
  let end = p
  while (all[end]) end++
  return new TextDecoder().decode(all.slice(p, end))
}

/** Copies `data` into the module for one call, then frees it. */
function withBytes(data, call) {
  const p = lib.tinyasr_alloc(data.length)
  bytes().set(data, p)
  try {
    return call(p, data.length)
  } finally {
    lib.tinyasr_dealloc(p, data.length)
  }
}

/** `call(err, size)` returns a pointer, or 0 and a reason in `err`. */
function orThrow(call) {
  const err = lib.tinyasr_alloc(512)
  bytes()[err] = 0
  try {
    const p = call(err, 512)
    if (!p) throw new Error(readString(err) || 'tinyasr failed')
    return p
  } finally {
    lib.tinyasr_dealloc(err, 512)
  }
}

function load({ wasm, vad, model }) {
  const env = { now: () => performance.now() / 1000 }
  lib = new WebAssembly.Instance(new WebAssembly.Module(wasm), { env }).exports
  models = withBytes(new Uint8Array(model), (m, mSize) =>
    withBytes(new Uint8Array(vad), (v, vSize) => orThrow((err, size) => lib.tinyasr_load(m, mSize, v, vSize, err, size)))
  )
  postMessage({ type: 'ready' })
}

function start(lang) {
  if (session) lib.tinyasr_session_free(session)
  session = 0
  committed = []
  const code = new TextEncoder().encode(`${lang}\0`)
  // beam 8: hears amounts better than beam 1 (the demo's choice), for about 20% more work
  session = withBytes(code, (l) => orThrow((err, size) => lib.tinyasr_session_new(models, l, lib.tinyasr_clock(), 8, 0, err, size)))
}

/** Words to text: a space before each word, unless it is joined to the last one. */
function join(words) {
  return words.map((w, i) => (i && !w.join ? ' ' : '') + w.text).join('')
}

function report(json, final) {
  let open = []
  let changed = final
  for (const e of JSON.parse(json)) {
    if (e.type === 'commit') committed.push(...e.words)
    else if (e.type === 'partial') open = [...e.open, ...e.tail]
    else continue
    changed = true
  }
  if (changed) postMessage({ type: 'text', text: join([...committed, ...open]).trim(), final })
}

function audio(pcm) {
  if (!session) return
  const raw = new Uint8Array(pcm.buffer, pcm.byteOffset, pcm.byteLength)
  report(withBytes(raw, (p) => readString(lib.tinyasr_session_push(session, p, pcm.length))), false)
}

function stop() {
  if (!session) return postMessage({ type: 'text', text: '', final: true })
  report(readString(lib.tinyasr_session_finish(session)), true)
  lib.tinyasr_session_free(session)
  session = 0
}

onmessage = ({ data }) => {
  try {
    if (data.type === 'load') load(data)
    else if (data.type === 'start') start(data.lang)
    else if (data.type === 'audio') audio(data.pcm)
    else if (data.type === 'stop') stop()
  } catch (e) {
    postMessage({ type: 'error', text: String(e?.message ?? e) })
  }
}
