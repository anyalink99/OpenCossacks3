# Delphi Variants Initialization and Finalization

290 unique bytes outside the historical index have been installed from the [editable Variants unit](../../recovered/pascal-fast-script-98af/VariantView98af.pas). Initialization configures the Variant conversion, copy, and clear handlers, prepares `EmptyParam`, and initializes the type-list critical section. Finalization clears that list, deletes the critical section, and releases managed unit values.

The [proof](proof.json) records both startup-table entries, detailed MAP lines, full CFG, the ABI of the five handlers, and exact relocation replay. It links the Win32 API calls to the import table, matches the dynamic array RTTI for `TCustomVariantType`, and verifies the 21 strings in the type table. Data bytes, handler slots, and dependent procedures retain their existing owners.

To reproduce, run `verify.py` under an active guarded run with the [two ranges](cases.json). To test an edit, use a separate clone and [build the mixed EXE](../../recovered/README.md). In an owned process, verify custom Variant type registration, conversion, copying, and clearing, then terminate the process and verify type-list cleanup. Source edits and in-game execution remain pending.
