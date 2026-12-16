# VCL Dialogs, Column Streaming, and Control Visibility State

`TOpenDialog.Execute`, `TSaveDialog.Execute`, `InitGlobals`, `WriteCols`, and `TWinControl.UpdateControlState` are installed from Pascal. Fresh Delphi MAP, full CFG, and relocation replay confirm 446 unique bytes, including seven cleanup-handler bytes outside the historical index. [Bounds](forecast.json) · [Proofs](proof.json)

The dialogs pass the corresponding Win32 callback to `DoExecute`. Message and window-atom registration rely on verified C strings and Delphi cells. `WriteCols` checks list state, writes the collection to a stream, frees the writer, and rewinds the stream position in `finally`.

`UpdateControlState` checks ancestor visibility before calling `UpdateShowing`. The `UpdateShowing` binding covers the full body including the handler that restores visibility state and re-raises the exception. Installing `UpdateShowing` itself is deferred until the builder supports that profile; this dependency contributes zero bytes to the counter.

After editing, build the [full EXE](../../recovered/README.md). Test cancellation and file selection in both dialogs, column serialization, and child window visibility transitions. Source-edit and execution verification remain pending.
