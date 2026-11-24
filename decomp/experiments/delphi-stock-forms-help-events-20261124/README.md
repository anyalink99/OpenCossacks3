# Legacy Forms help events

This round installs the Forms help event dispatcher and `TApplication.HelpContext`. The dispatcher selects the active custom form's `OnHelp` handler before the application handler. `HelpContext` preserves the callback result and consults the help system when the callback permits it.

The stock Forms unit provides the event declaration, the active form lookup and the interface call. The recovered version keeps the event dispatch in its own callable boundary. The proof checks the exact Delphi MAP declarations, the native addressing of `Screen` and `Application`, method pointer slots, complete CFG and all relocation targets. The cleanup jump and continuation add 16 bytes beyond the historical index.

The mixed build installs 235 Pascal bytes, including 219 inside the old index. Runtime and source-edit validation are pending.
