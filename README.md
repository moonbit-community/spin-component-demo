# Spin Imports

MoonBit guest bindings for the Spin services in [Spin 4.3.1's
`spin:up/platform@4.1.0`](https://github.com/spinframework/spin/blob/v4.3.1/wit/deps/spin%404.1.0/world.wit).
This is a service subset, not the full WASI world or a standalone component.

Import the packages you need in `moon.pkg`:

```moonbit
import {
  "moonbit-community/spin_imports/interface/spin/variables/variables",
  "moonbit-community/spin_imports/interface/spin/mqtt/mqtt",
}
```

The new `spin:*` packages use async APIs, including streams and futures.
PostgreSQL uses 4.2.0, SQLite 3.1.0 and the other new services 3.0.0.
SQL types now belong to each database package. Only LLM still uses
`fermyon:spin/llm@2.0.0`. Guests need linear-memory Wasm and a Spin host.

## Spin HTTP example

The [handler](example/gen/interface/wasi/http/handler/handle.mbt) directly
exports `wasi:http/handler@0.3.3` and reads the Spin variable `recipient`.
With MoonBit, just, wasm-tools and Spin 4.3.1 installed, run from the root:

```sh
spin up --build
```

In another terminal, run `curl http://127.0.0.1:3000/` for `Hello, MoonBit!`.
Restart with `SPIN_VARIABLE_RECIPIENT=Ada spin up` for `Hello, Ada!`.
`just build` packages and validates the component without starting Spin.

## Development

- `just check` runs the Wasm build, tests and checks without fetching WIT.
  Tests cover ABI helpers and discriminants, not live host services.
- `just fetch` verifies the release against `spin.sha256` and runs `wkg fetch`.
  Spin uses local overrides; the example locks WASI HTTP in `example/wkg.lock`.
  `just update` refreshes those pins
  and validates the WIT package; change the release and checksum to upgrade.
- `just generate` runs the above WIT steps and regenerates the bindings using
  `wkg` 0.16.3, `wasm-tools` and `wit-bindgen` 0.64.1. Private helper order
  may vary between runs. Run `just check` afterwards.
