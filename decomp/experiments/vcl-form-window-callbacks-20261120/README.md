# VCL Forms Window Callbacks

Four bodies totaling 389 bytes from `Forms.pas`. [Bounds](forecast.json) · [Proof](proof.json)

`FindGlobalComponent` looks up components via the existing `TScreen`. The window
callback `DoDisableWindow` appends an allocated `PTaskWindow` node to the list of
the caller `DisableTaskWindows`, which restores state and passes the list to the
window re-enabling code. `HintMouseThread` borrows the stop event from
`HookHintHooks`. Nested `GetRealScrollPosition` reads the full scrollbar thumb
position via `FlatSB_GetScrollInfo`.

The proof binds `Screen` and `Application` to their VCL initializer; application
fields remain in the original ABI. List and active-window bindings are verified
in `DisableTaskWindows`. The thread ID and event handle are linked to
`GetCurrentThreadId`, `WaitForSingleObject`, and `CreateEventA`. The FlatSB
binding verifies loading the named function from ComCtl32, the User32 fallback
call, and the function cell address.

After editing `Forms.pas`, build the [full EXE](../../recovered/README.md).
In an isolated windowed launch, verify component lookup, a nested modal dialog,
and dragging a list scrollbar with a range greater than 32767.
The hint thread requires a separate DLL scenario with event-based shutdown.
Edit and runtime checks are pending.
