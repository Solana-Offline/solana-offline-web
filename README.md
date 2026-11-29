# Web Experience

![Web Experience](https://raw.githubusercontent.com/Solana-Offline/.github/main/profile/assets/banner-web.svg)

Landing page construida con Haskell + Miso, con módulos `SolanaOffline.App`, `Data`, `I18n`, `Landing` y `Types`. El paquete declara compilación a WebAssembly cuando el target es `wasm32`; la publicación visible es la landing desplegada en Vercel.

## Desarrollo

Requiere GHC/Cabal y el toolchain WASM de Miso para el target correspondiente.

```bash
cabal build
cabal run solana-offline-web
```

La página usa recursos locales en `static/`, el sistema Nocturne/Paper y contenido centralizado en `app/SolanaOffline/Data.hs`. URL: [solana-offline-web.vercel.app](https://solana-offline-web.vercel.app/).

La landing describe artefactos `v0.1.0`, pero sus manifiestos mantienen `downloadUrl: null`; por eso no se presentan botones de descarga públicos aquí. No se realizó redeploy en esta fase.

Volver a [README raíz](../README.md) · [Desktop](../solana-offline-desktop/README.md) · [Contracts](../solana-offline-contracts/README.md).
