.PHONY: update build serve dev

update:
	wasm32-wasi-cabal update

# Refresh the package index explicitly with `make update`; builds do not require it.
build:
	wasm32-wasi-cabal build solana-offline-web
	rm -rf public
	mkdir -p public
	cp -R static/. public/
	@wasm="$$(wasm32-wasi-cabal list-bin solana-offline-web)" && \
		libdir="$$(wasm32-wasi-ghc --print-libdir)" && \
		"$$libdir/post-link.mjs" --input "$$wasm" --output public/ghc_wasm_jsffi.js && \
		cp "$$wasm" public/app.wasm

serve:
	http-server public

dev: build
	http-server public
