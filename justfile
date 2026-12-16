check:
    moon check --target wasm --deny-warn
    moon build --target wasm --deny-warn
    moon test --target wasm --deny-warn

# wit-bindgen 0.64.1. Only replace generated .mbt files, never the legacy
# package paths, compatibility manifests, tests or public ffi package.
regenerate:
    mkdir -p _build/spin-wit
    cp wit/deps/spin@2.0.0/*.wit _build/spin-wit/
    patch -d _build/spin-wit -p4 < spin-wit.patch
    wit-bindgen moonbit --project-name moonbit-community/spin_imports --derive-eq --derive-debug --derive-error --ignore-stub --ignore-module-file --out-dir _build/bindings _build/spin-wit
    cp _build/bindings/interface/fermyon/spin/key-value/*.mbt interface/fermyon/spin/keyValue/
    cp _build/bindings/interface/fermyon/spin/rdbms-types/*.mbt interface/fermyon/spin/rdbmsTypes/
    cp _build/bindings/interface/fermyon/spin/llm/*.mbt interface/fermyon/spin/llm/
    cp _build/bindings/interface/fermyon/spin/mqtt/*.mbt interface/fermyon/spin/mqtt/
    cp _build/bindings/interface/fermyon/spin/mysql/*.mbt interface/fermyon/spin/mysql/
    cp _build/bindings/interface/fermyon/spin/postgres/*.mbt interface/fermyon/spin/postgres/
    cp _build/bindings/interface/fermyon/spin/redis/*.mbt interface/fermyon/spin/redis/
    cp _build/bindings/interface/fermyon/spin/sqlite/*.mbt interface/fermyon/spin/sqlite/
    cp _build/bindings/interface/fermyon/spin/variables/*.mbt interface/fermyon/spin/variables/
    moon fmt
