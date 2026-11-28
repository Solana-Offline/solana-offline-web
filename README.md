# Solana Offline

The frontend is written in Haskell with Miso and targets WebAssembly.

## Build and run

On Windows, use WSL2 with Nix and flakes enabled. From the repository directory:

```sh
nix develop .#wasm --command bash -c 'make build'
nix develop .#wasm --command bash -c 'make serve'
```

Then open <http://localhost:8080>. `make dev` builds the frontend and starts the
local server in one command:

```sh
nix develop .#wasm --command bash -c 'make dev'
```

The WebAssembly loader currently fetches the browser WASI shim from jsDelivr.
