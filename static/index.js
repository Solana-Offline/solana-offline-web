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

const refreshHostedReleaseMetadata = () => {
  const assets = {
    "SolanaOffline-0.1.0-windows-x64-portable.zip": "https://github.com/Solana-Offline/solana-offline-desktop/releases/download/v0.1.0/SolanaOffline-0.1.0-windows-x64-portable.zip",
    "SolanaOffline-0.1.0-linux-x64.deb": "https://github.com/Solana-Offline/solana-offline-desktop/releases/download/v0.1.0/SolanaOffline-0.1.0-linux-x64.deb",
    "SolanaOffline-0.1.0-linux-x64-portable.tar.gz": "https://github.com/Solana-Offline/solana-offline-desktop/releases/download/v0.1.0/SolanaOffline-0.1.0-linux-x64-portable.tar.gz",
  };
  document.querySelectorAll(".artifact-grid .artifact-card").forEach((card) => {
    const filename = card.querySelector(".filename")?.textContent?.trim();
    const link = card.querySelector(".artifact-link");
    if (!filename || !link) return;
    if (assets[filename]) link.href = assets[filename];
    if (filename.includes("android")) link.href = "https://github.com/Solana-Offline/solana-offline-android/releases/tag/v0.1.0";
    const status = card.querySelector(".pending-label");
    if (status) status.textContent = "Public release published";
  });
};
const releaseRefreshTimer = setInterval(refreshHostedReleaseMetadata, 250);
refreshHostedReleaseMetadata();
await instance.exports.hs_start();

// Keep release metadata current even when the hosted WASM artifact is cached.
const releaseAssets = {
  "SolanaOffline-0.1.0-windows-x64-portable.zip": "https://github.com/Solana-Offline/solana-offline-desktop/releases/download/v0.1.0/SolanaOffline-0.1.0-windows-x64-portable.zip",
  "SolanaOffline-0.1.0-linux-x64.deb": "https://github.com/Solana-Offline/solana-offline-desktop/releases/download/v0.1.0/SolanaOffline-0.1.0-linux-x64.deb",
  "SolanaOffline-0.1.0-linux-x64-portable.tar.gz": "https://github.com/Solana-Offline/solana-offline-desktop/releases/download/v0.1.0/SolanaOffline-0.1.0-linux-x64-portable.tar.gz",
};
const androidRelease = "https://github.com/Solana-Offline/solana-offline-android/releases/tag/v0.1.0";

const syncReleaseMetadata = () => {
  document.querySelectorAll(".artifact-grid .artifact-card").forEach((card) => {
    const filename = card.querySelector(".filename")?.textContent?.trim();
    const link = card.querySelector(".artifact-link");
    if (!filename || !link) return;
    const asset = releaseAssets[filename];
    if (asset) {
      link.href = asset;
      link.textContent = "Download artifact";
    } else if (filename.includes("android")) {
      link.href = androidRelease;
      link.textContent = "Open Android release page";
    }
    const status = card.querySelector(".pending-label");
    if (status && status.textContent !== "Public release published") status.replaceChildren("Public release published");
  });
};

syncReleaseMetadata();
new MutationObserver(syncReleaseMetadata).observe(document.body, { childList: true, subtree: true });
clearInterval(releaseRefreshTimer);
