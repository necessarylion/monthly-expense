import micWorkletUrl from '@/vendor/tinyasr/mic-worklet.js?url&no-inline'
import modelUrl from '@/vendor/tinyasr/my.tzf.gz?url'
import vadUrl from '@/vendor/tinyasr/silero_vad.onnx.gz?url'
import relaxedWasmUrl from '@/vendor/tinyasr/tinyasr-relaxed.wasm?url'
import wasmUrl from '@/vendor/tinyasr/tinyasr.wasm?url'

/**
 * Burmese (and mixed English) speech to text, on the device: tinyasr in a
 * Web Worker. The audio never leaves the browser. The engine and the model
 * (about 38 MB) download on first use and stay in Cache Storage.
 */
const CACHE = 'voice'
const MODEL_BYTES = 35_838_550

interface Mic {
  stream: MediaStream
  context: AudioContext
}

export class VoiceInput {
  private worker: Worker | null = null
  private mic: Mic | null = null
  private readonly abort = new AbortController()
  private finish: ((text: string) => void) | null = null
  private fail: ((error: Error) => void) | null = null
  private onLevel: (level: number) => void = () => {}
  /** Resolves when the engine is ready. Set by the first `start()`. */
  private ready: Promise<void> | null = null

  /**
   * Opens the microphone and records at once. The engine loads behind it (the
   * first time) and then catches up, so no words are lost. `onProgress` goes
   * from 0 to 1 while the model downloads. `onLevel` gets how loud the voice
   * is, 0 to 1, about 25 times a second.
   */
  async start(onProgress: (done: number) => void, onLevel: (level: number) => void): Promise<void> {
    this.onLevel = onLevel
    if (!this.ready) {
      this.ready = this.load(onProgress)
      // `stop()` reports the failure.
      this.ready.catch(() => {})
    }
    this.send({ type: 'start', lang: 'my' })
    await this.openMic(true)
  }

  /** Stops the microphone. Returns all the text. Throws if the engine failed to load. */
  async stop(): Promise<string> {
    this.closeMic()
    await this.ready
    return new Promise((resolve, reject) => {
      this.finish = resolve
      this.fail = reject
      this.worker?.postMessage({ type: 'stop' })
    })
  }

  /** Stops everything and frees the memory (the model needs a lot). */
  dispose(): void {
    this.abort.abort()
    this.closeMic()
    this.worker?.terminate()
    this.worker = null
  }

  /** To the worker, in order, as soon as it is ready. */
  private send(message: object, transfer: Transferable[] = []): void {
    this.ready?.then(() => this.worker?.postMessage(message, transfer)).catch(() => {})
  }

  private async load(onProgress: (done: number) => void): Promise<void> {
    const [code, vad, model] = await Promise.all([
      this.engine(),
      this.file(vadUrl).then(gunzip),
      this.file(modelUrl, onProgress).then(gunzip),
    ])
    void dropOldFiles([relaxedWasmUrl, wasmUrl, vadUrl, modelUrl])
    this.abort.signal.throwIfAborted()
    const worker = new Worker(new URL('../vendor/tinyasr/worker.js', import.meta.url), { type: 'module' })
    this.worker = worker
    try {
      await new Promise<void>((resolve, reject) => {
        this.fail = reject
        this.abort.signal.addEventListener('abort', () => reject(this.abort.signal.reason))
        worker.onerror = (e) => this.fail?.(new Error(e.message || 'The speech worker failed'))
        worker.onmessage = ({ data }) => {
          if (data.type === 'ready') resolve()
          else if (data.type === 'error') this.fail?.(new Error(data.text))
          else if (data.final) this.finish?.(data.text)
        }
        worker.postMessage({ type: 'load', wasm: code, vad, model }, [code, vad, model])
      })
    } catch (e) {
      worker.terminate()
      this.worker = null
      throw e
    }
  }

  /** The relaxed SIMD build where the browser can run it (faster), else the plain one. */
  private async engine(): Promise<ArrayBuffer> {
    const relaxed = await this.file(relaxedWasmUrl)
    return WebAssembly.validate(relaxed) ? relaxed : this.file(wasmUrl)
  }

  /** From Cache Storage, else downloaded and kept there. */
  private async file(url: string, onProgress?: (done: number) => void): Promise<ArrayBuffer> {
    const cache = await caches.open(CACHE).catch(() => null)
    const kept = await cache?.match(url)
    if (kept) return kept.arrayBuffer()
    const res = await fetch(url, { signal: this.abort.signal })
    // A file of an older deploy is gone: the server answers with index.html.
    if (!res.ok || !res.body || res.headers.get('content-type')?.includes('text/html')) {
      throw new Error(`Could not download ${url}`)
    }
    const parts: Uint8Array<ArrayBuffer>[] = []
    let size = 0
    const reader = res.body.getReader()
    for (;;) {
      const { done, value } = await reader.read()
      if (done) break
      parts.push(value)
      size += value.length
      onProgress?.(Math.min(1, size / MODEL_BYTES))
    }
    const blob = new Blob(parts)
    // No room to keep it: it works now, and downloads again next time.
    await cache?.put(url, new Response(blob)).catch(() => {})
    return blob.arrayBuffer()
  }

  /**
   * `raw`: no echo cancellation or noise suppression; the model was trained
   * on raw audio. Some devices give only silence that way, so after 2 silent
   * seconds this opens the microphone again with the browser's processing.
   */
  private async openMic(raw: boolean): Promise<void> {
    const audio = raw ? { echoCancellation: false, noiseSuppression: false, autoGainControl: false } : true
    const last = this.mic
    const stream = await navigator.mediaDevices.getUserMedia({ audio })
    if (this.mic !== last) {
      // stop() was called while the browser opened the microphone.
      stream.getTracks().forEach((track) => track.stop())
      return
    }
    const mic: Mic = { stream, context: new AudioContext() }
    this.closeMic()
    this.mic = mic
    try {
      this.abort.signal.throwIfAborted()
      await mic.context.audioWorklet.addModule(micWorkletUrl)
      this.abort.signal.throwIfAborted()
      const node = new AudioWorkletNode(mic.context, 'mic-16k')
      let heard = 0
      let silent = raw
      node.port.onmessage = ({ data: pcm }: MessageEvent<Float32Array>) => {
        if (this.mic !== mic) return
        this.onLevel(loudness(pcm))
        if (silent) {
          silent = pcm.every((v) => Math.abs(v) < 0.001)
          heard += pcm.length
          if (silent && heard >= 2 * 16000) {
            silent = false
            void this.openMic(false).catch((e) => this.fail?.(e))
            return
          }
        }
        this.send({ type: 'audio', pcm }, [pcm.buffer])
      }
      mic.context.createMediaStreamSource(stream).connect(node)
      // Not awaited: with no tap on the page yet, a browser may never answer.
      if (mic.context.state === 'suspended') void mic.context.resume()
    } catch (e) {
      if (this.mic === mic) this.closeMic()
      throw e
    }
  }

  private closeMic(): void {
    this.mic?.stream.getTracks().forEach((track) => track.stop())
    void this.mic?.context.close()
    this.mic = null
  }
}

/** 0 to 1 on a decibel scale, like the ear: -50 dB (a quiet room) is 0, -8 dB is 1. The power spreads the loud part. */
function loudness(pcm: Float32Array): number {
  const power = pcm.reduce((sum, v) => sum + v * v, 0) / pcm.length
  return Math.min(1, Math.max(0, (10 * Math.log10(power + 1e-9) + 50) / 42)) ** 1.5
}

/** Unpacks gzip. The dev server may have unpacked it already. */
async function gunzip(data: ArrayBuffer): Promise<ArrayBuffer> {
  const [a, b] = new Uint8Array(data, 0, 2)
  if (a !== 0x1f || b !== 0x8b) return data
  return new Response(new Blob([data]).stream().pipeThrough(new DecompressionStream('gzip'))).arrayBuffer()
}

/** The names have a hash, so a new version leaves the old files behind. */
async function dropOldFiles(current: string[]): Promise<void> {
  const keep = new Set(current.map((url) => new URL(url, location.href).href))
  const cache = await caches.open(CACHE).catch(() => null)
  for (const request of (await cache?.keys()) ?? []) {
    if (!keep.has(request.url)) await cache?.delete(request)
  }
}
