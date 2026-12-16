# Spin Imports

MoonBit guest bindings for `fermyon:spin@2.0.0` from Spin 3.1.1.
These imports require a Spin host and linear-memory Wasm (`--target wasm`).

Include `fermyon:spin/platform@2.0.0` in your WIT world, then import the
packages you need in `moon.pkg`:

```moonbit
import {
  "moonbit-community/spin_imports/interface/fermyon/spin/variables",
  "moonbit-community/spin_imports/interface/fermyon/spin/keyValue",
}
```

The guest supplies its own exports, memory and canonical allocator. Use
UTF-16 string encoding and release each open store once with `store.drop()`.
Generated types now derive `Debug` instead of `Show`.

## Checks and regeneration

- `just check` checks, builds and tests the Wasm packages. The tests cover
  ABI helpers and MQTT/SQL discriminants, not host services.
- `just regenerate` requires `wit-bindgen` 0.64.1, `patch` and MoonBit.
  It adapts a temporary copy of the vendored WIT for Spin-only imports
  and preserves the `keyValue` and `rdbmsTypes` package paths. Private
  Wasm helpers may appear in a different order between runs.
