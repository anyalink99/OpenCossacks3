# ComObj Unit Initialization and Finalization

Two bodies totaling 212 bytes outside the historical index. [Boundaries](forecast.json) · [Proofs](proof.json)

The initializer loads Ole32 functions, hooks Variant, ID-dispatch, and
`safecall` handlers, and registers the COM initializer for the EXE.
The finalizer clears pointers, frees the manager list, and invokes
`CoUninitialize` when initialization succeeded.
Verified the unit counter, native RTL state consumers,
`finally`, and freeing of the five `ThreadStrs` strings.

`DispCallByID` and `SafeCallError` remain native bindings.
`VarDispInvoke`, the loader, and the thread initializer are already installed from Pascal.
After editing, build the [full EXE](../../recovered/README.md) and verify
in an isolated scenario: registration order, OLE error handling,
interface cleanup, and absence of late calls through cleared pointers.
Edit and execution tests are pending.
