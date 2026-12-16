# VCL Window Creation and Hints

`TWinControl.CreateWnd`, `TApplication.SetHint`, and `TCustomApplicationEvents.DoHint` are included in the build, totaling 725 unique bytes. Fresh MAP and direct calls from accepted CFGs confirmed the full bodies. Entries to `THintAction` and `EInvalidOperation` are bound via class metadata. [Bounds](forecast.json) · [Proof](proof.json)

The existing `InitWndProc` retains callback ownership. In both builds it writes `FHandle`, calls the Win32 API, and clears `CreationControl` before transferring control to the window object. This ABI, full CFG of source bodies, relocations, and byte-for-byte replay are verified.

After editing, build the [full EXE](../../recovered/README.md). Test window creation and message dispatch on a custom control, as well as scenarios with an assigned hint handler and with `THintAction`. These scenarios remain open.
