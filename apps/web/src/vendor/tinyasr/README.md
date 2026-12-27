# tinyasr

This folder has the speech-to-text engine of the app. It changes Burmese and
English speech to text in the browser.

Source: [dkaraush/tinyasr](https://github.com/dkaraush/tinyasr), commit
`39021c5372df3d311c9968583c60331e03ab097b`.

License: GPL-3.0-or-later. See [LICENSE](LICENSE). This license applies to all
the files in this folder.

| File                   | Contents                                   | Changed? |
| ---------------------- | ------------------------------------------ | -------- |
| `tinyasr.wasm`         | The engine                                 | No       |
| `tinyasr-relaxed.wasm` | The engine for browsers with relaxed SIMD  | No       |
| `my.tzf.gz`            | The Burmese model                          | No       |
| `silero_vad.onnx.gz`   | The model that finds speech in the audio   | No       |
| `worker.js`            | Runs the engine in a Web Worker            | Yes      |
| `mic-worklet.js`       | Changes the microphone audio to 16 kHz     | Yes      |

The two changed files come from the demo page of the project
(`web/index.html`).

To update the engine, copy the files that did not change from a new commit.
Then write the new commit in this file.
