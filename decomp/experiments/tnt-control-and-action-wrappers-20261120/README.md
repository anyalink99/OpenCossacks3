# TNT Unicode Messages and Action Propagation

Four bodies totaling 168 bytes. [Bounds](forecast.json) · [Proofs](proof.json)

`TTntCustomComboBox.ComboWndProc` routes messages to the Unicode handler and
forwards the rest to the base class. `TTntCustomListBox.LBGetTextLen`
selects the text-length handler. `TTntSpeedButton.ActionChange` and
`TTntHintAction.Assign` preserve the order of base and Unicode updates.
Owners are confirmed by virtual slots and DMT.

Three helper procedures are already installed from Pascal. The binding for
`TntCombo_ComboWndProc` is confirmed by instruction-shape matching and
both Win32 functions. Installing the helper body itself still requires
fully proving its CFG with nested `except` and `finally` blocks.

After editing, build the [full EXE](../../recovered/README.md). In an isolated
window scenario, test Unicode and IME input, text-length queries in a
virtual listbox, and caption/hint updates via actions.
Source-edit and runtime verification remain pending.
