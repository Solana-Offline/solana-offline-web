import {
  WASI,
  OpenFile,
  File,
  ConsoleStdout,
} from "https://cdn.jsdelivr.net/npm/@bjorn3/browser_wasi_shim@0.3.0/dist/index.js";
import ghcWasmJsffi from "./ghc_wasm_jsffi.js";

const args = [];
const env = ["GHCRTS=-H64m"];
const fds = [
  new OpenFile(new File([])),
  ConsoleStdout.lineBuffered((message) => console.log(`[WASI stdout] ${message}`)),
  ConsoleStdout.lineBuffered((message) => console.warn(`[WASI stderr] ${message}`)),
];
const wasi = new WASI(args, env, fds, { debug: false });
const instanceExports = {};

const { instance } = await WebAssembly.instantiateStreaming(fetch("/app.wasm"), {
  wasi_snapshot_preview1: wasi.wasiImport,
  ghc_wasm_jsffi: ghcWasmJsffi(instanceExports),
});

Object.assign(instanceExports, instance.exports);
wasi.initialize(instance);
document.getElementById("app-loading")?.remove();
await instance.exports.hs_start();
