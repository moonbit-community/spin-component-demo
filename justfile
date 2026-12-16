# Generated async runtime: deprecated core methods and opaque structs;
# generated service APIs reflect WIT results rather than MoonBit raises.
flags := "--target wasm --warn-list -20-78-102 --deny-warn"

check: build test
    moon check {{flags}}

build:
    moon build {{flags}}
    wasm-tools component embed example/wit _build/wasm/debug/build/moonbit-community/spin_imports/example/gen/gen.wasm --encoding utf16 -o _build/greeting.core.wasm
    wasm-tools component new _build/greeting.core.wasm -o _build/greeting.wasm
    wasm-tools validate --features cm-async _build/greeting.wasm
    wasm-tools component targets -w greeting example/wit _build/greeting.wasm

test:
    moon test {{flags}}

example: build
    wasm-tools component wit _build/greeting.wasm

# Spin has no default wkg registry. Verify the release before extracting.
fetch:
    mkdir -p _build/llm
    curl -fLsS https://codeload.github.com/spinframework/spin/tar.gz/refs/tags/v4.3.1 -o _build/spin-4.3.1.tar.gz
    shasum -a 256 -c spin.sha256
    tar -xzf _build/spin-4.3.1.tar.gz -C _build spin-4.3.1/wit/deps
    cp _build/spin-4.3.1/wit/deps/spin@2.0.0/llm.wit _build/llm/
    printf 'package fermyon:spin@2.0.0;\n' > _build/llm/package.wit
    wkg fetch -t wit
    cd example && wkg fetch -t wit

# Local overrides are refreshed by fetch, not registry version resolution.
update: fetch
    wkg build -o _build/imports.wasm
    wasm-tools validate _build/imports.wasm

generate: update generate-http
    wit-bindgen moonbit --project-name moonbit-community/spin_imports --derive-eq --derive-debug --derive-error --ignore-stub --ignore-module-file --out-dir _build/v4 wit
    cp -R _build/v4/interface _build/v4/async-core .
    moon fmt

# Share the service bindings' async runtime with the HTTP handler.
generate-http:
    wit-bindgen moonbit --project-name moonbit-community/spin_imports --gen-dir example/gen --ignore-module-file --ignore-stub --out-dir _build/http example/wit
    cp -R _build/http/interface/wasi/clocks interface/wasi/
    cp _build/http/interface/wasi/http/types/*.mbt interface/wasi/http/types/
    cp -R _build/http/example/gen example/

alias regenerate := generate
