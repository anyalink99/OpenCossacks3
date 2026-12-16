# Delphi Thread COM Initialization

One body of 118 bytes outside the historical index. [Boundaries](forecast.json) · [Proofs](proof.json)

`InitComObj` invokes the saved initialization handler and chooses
`CoInitializeEx` or `CoInitialize`. The result is required by the finalizer for
`CoUninitialize`. Multi-threaded mode links to the RTL flag read by
the allocator and set by native `BeginThread`.

Ownership is confirmed by the pointer write in the unit initializer, which
calls previously proven `LoadComExProcs`. Verified the initial COM flags
value, both branches, previous handler pointer, and consumer of the
completion flag. The unit initializer and its finalizer retain
existing bindings.

After editing, build the [full EXE](../../recovered/README.md) and test
startup and shutdown for each COM mode in an isolated scenario,
including both successful and failed initialization. Edit and
execution tests are pending.
