// SPDX-License-Identifier: GPL-3.0-or-later
// Microphone audio at the device's rate -> 16 kHz mono in 40 ms pieces. Adapted from the demo page of
// https://github.com/dkaraush/tinyasr (web/index.html). See README.md in this folder.
class Mic16k extends AudioWorkletProcessor {
  step = sampleRate / 16000
  at = 0
  lastRaw = 0
  lastSmooth = 0
  out = []

  process([[input]]) {
    if (!input) return true
    const n = input.length
    const smooth = new Float32Array(n)
    for (let i = 0; i < n; i++) {
      const before = i > 0 ? input[i - 1] : this.lastRaw
      const after = i + 1 < n ? input[i + 1] : input[i]
      smooth[i] = this.step >= 2 ? (before + input[i] + after) / 3 : input[i]
    }
    let t = this.at
    while (t < n - 1) {
      const k = Math.floor(t)
      const a = k < 0 ? this.lastSmooth : smooth[k]
      this.out.push(a + (smooth[k + 1] - a) * (t - k))
      t += this.step
    }
    this.at = t - n
    this.lastRaw = input[n - 1]
    this.lastSmooth = smooth[n - 1]
    if (this.out.length >= 640) {
      const piece = Float32Array.from(this.out)
      this.out = []
      this.port.postMessage(piece, [piece.buffer])
    }
    return true
  }
}
registerProcessor('mic-16k', Mic16k)
