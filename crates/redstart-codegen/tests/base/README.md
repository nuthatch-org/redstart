# Experimental Base Initialize fixture

Run `redstart build --backend rust crates/redstart-codegen/tests/base` from the
repository root. The result is `build/src/mappings.rs` inside the fixture.
The default build still targets AssemblyScript. The Rust output is source for
a native host, with no graph-cli manifest or Wasm binary.

The ABI subsets come from deployment
`Qmbsc6XQWbiv4DfLVfaNciScqYLyDWUYjWzrFBbzzmRsMB` on Base.
The fixture models one Initialize with new tokens and empty pool intervals.
It assumes zero initial prices and empty whitelists. It does not handle native
currency overrides, bytes32 fallbacks, previous entities or subsequent events.
The recording host exercises synthetic values, including a reverted call.
It does not establish historical field values, write order or PoI parity.

The generated handler accepts a host bound to one decoded event. The host
must preserve signed integers and Graph decimal semantics, read contracts at
the event block and stage creations in order through graph-node's entity cache.
An error must discard the handler's changes. Only graph-store should commit
the block. A graph-node adapter is still needed before replaying blocks
25350988 through 25352987 and comparing every field and the final PoI.
