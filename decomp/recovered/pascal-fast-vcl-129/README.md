# Menu, mask, registry and editor-support source

This source layer compiles the original Delphi 7 Menus, MaskUtils, Registry,
ListActns, HelpIntfs, Clipbrd and ToolWin units using the pinned carrier. The
selected methods cover mask parsing, list-action synchronization, registry
type queries, clipboard bitmap transfer, help lifecycle and tool-window
borders. Original source bytes, archive names and hashes appear in upstream.json.

Use the original public method and type contracts. The game retains
ownership of menu objects, clipboard/registry handles, COM interface
lifetimes, VMTs, initialized state and unselected native code. The proof
identifies typed mask and border data and Menu initializer allocations. The
carrier startup, data and class instances remain outside the mixed image.

```powershell
python decomp/experiments/fast-vcl-129/verify.py
python decomp/decomp.py mixed build --project recovered
```

A source edit needs a separate proof that preserves the affected original
signatures, native ownership and output layout. Build the edited mixed image
and exercise the corresponding action with owned game assets and processes.
Source-edit and runtime demonstrations are pending. Unresolved Menu, HelpIntfs
and Registry data and calls remain future recovery work.
