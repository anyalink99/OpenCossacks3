# ListView Columns, ComboBox Destruction, and WinHelp Setup

`ReadCols` inside `TCustomListView.CreateWnd`, `TCustomCombo.Destroy`, and `TWinHelpViewer.MakeWinHelpHappy` are installed into the build, totaling 362 unique bytes. Fresh MAP, direct calls from accepted CFGs, ABI, relocation, and exact replay are verified. [Bounds](forecast.json) · [Proofs](proof.json)

`ReadCols` preserves the existing nested-procedure ABI and uses `TReader` on the control's owned stream. ComboBox destruction uses the existing Forms wrapper. WinHelp preserves the existing window-busy check and system ABI. None of these dependencies receive additional ledger credit.

After editing, build the [full EXE](../../recovered/README.md). Test reading columns from a controlled stream, closing a ComboBox with an active window, and enumerating help windows in an isolated copy. These scenarios remain pending.
