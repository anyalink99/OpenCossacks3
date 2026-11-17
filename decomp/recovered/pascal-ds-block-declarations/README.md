# Block array and variable declarations

Two installed complete Pascal bodies / **330 outside-index instruction bytes**.
The original104-byte TDSProgramBlock VMT independently supplies the entry roots
at+3C (array reuse/creation,204 bytes) and+2C (variable creation,126 bytes).
No mask storage, metadata, view/factory stub or existing dependency is credited.

GetOrCreateArray looks up a supplied name, or generates a canonical name for
lookup when the name is empty. It reuses an existing kind6 array only if bounds
and element identity match; flags are not compared. Otherwise it creates and
adds a new array through the accepted constructor/type-table APIs. The original
AName is passed to construction even when a generated name was used for lookup;
the source constructor handles anonymous naming itself.

NewVariable returns nil when scope flag2 is set, any existing symbol has the
name, or the supplied type is nil. It removes flags3/5/8, adds flag10 in the
constructor argument, and attaches a nonnil result through native virtual slot34.
The actual8-byte TPoint is copied by value. The already accepted variable
constructor governs Tag/flag4 behavior and stores the coordinates. No new
duplicate-name, bounds, rollback or nil-scope policy is introduced.

TDeclarationBlock is a borrowed104-byte view. Only its proven Flags prefix and
declared native slots are used; the inherited descriptor variant tails are
not owning block fields. Never allocate/copy/free this view. The array64 and
variable40 factories always bind to their original native class cells; carrier
VMTs are not installed. Bounds and element fields use the actual source types.

The main build now supplies both declaration bodies from source. Name lookup,
array naming, array construction, variable construction and table insertion all
resolve to already accepted source through explicit bindings, without duplicate
credit. Original VMT/metadata, stock managed-string/copy/exception runtimes and
the readonly flags masks remain native dependencies. Other declaration kinds,
full parsing/name-resolution policy and reentrant mutation behavior remain open.

[Proof, independent ownership and checks](../../experiments/ds-block-declarations-20261117/README.md).

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/ds-block-declarations-20261117/verify.py
python tools/recovery_fast_validate.py --claim WINDOW --cache C:/cossacks-deep/.local/v54final --workers 4
```

Use the configured interpreter. Edits to reuse, gating, flags or attachment
need an experimental full EXE and owned fixtures for duplicate names, array
compatibility, owner-filtered tables, coordinates and failure cleanup. The
baseline path rejects changed bytes. Source-edit, CPU execution and game
runtime remain **pending**.
