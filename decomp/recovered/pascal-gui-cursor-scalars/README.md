# GUI cursor policy and refresh

Eight editable Pascal methods cover coordinates, index/enabled policy, catalog
lookup, host/catalog attachment and refresh: 402 indexed bytes. The installed
layer retains the historical name `gui-cursor-scalars`. This is a connected GUI
increment, not a complete cursor subsystem or independent engine.

## API and ownership

`CursorScalars.TCursorView.SetCoordinates(X,Y)` converts signed integers to Single
and writes the borrowed position at `+$44`. `SetCursorIndex` and `SetCursorFlag`
refresh only on a changed value. The flag is the refresh implementation's enabled
state. Their typed forwarding anchor calls `CursorRuntime.TCursorRuntimeView.Refresh`;
the native linker binds that anchor directly to the recovered entry `005A6BA0`.
The forwarding helper itself is neither installed nor credited.

`TCursorCatalogView.CursorAt` returns a borrowed item by zero-based collection
index using the pinned Classes RTL. `FindByID` returns the first item with a
matching signed ID, or nil. Duplicate IDs preserve collection order.
`AttachCatalog` / `AttachHost` store borrowed pointers and immediately refresh.
`Refresh` requires both pointers before doing any work. Icon mode passes the
signed 16-bit index (or -1 when disabled) to the host and hides the resource view.
Resource mode disables the host icon, finds the item, updates visibility and,
for a visible item with a resource, assigns material and integer-to-Single sizes.
A missing item/resource clears material; a disabled cursor only changes visibility.

All declarations are **borrowed native prefixes**, never owning classes. Do not
call Create/NewInstance/Free, copy them as objects or finalize their managed fields.
`TCursorView` is `$194` bytes, while `TCursorRuntimeView` needs `$198`; a scalar
prefix alone is insufficient storage for Refresh. Native item name/catalog filename
AnsiStrings remain owned by the engine and these methods do not modify them.
Returned items, host, catalog, position, resource and material have native lifetimes.
No bounds checks are added to the original CursorAt contract.

## Dependencies removed and retained

The scalar methods now reach a recovered Pascal refresh, catalog access and ID
lookup through explicit symbols; these five bodies no longer come from opaque
original code. Width/height services `00876B7C/00876B9C` reuse the accepted
script-services91 Pascal bodies, with zero second credit. Their compiler anchors
retain the explicit stack-Single ABI. The fixed-address build still needs native
host icon `0057C630`, material setter `004CD0F4`, virtual visibility slot `+$38`,
native VMT/data and object/resource ownership. Classes collection/list operations
remain pinned RTL dependencies. None of the service/virtual anchors are installed.

Constructors, destructors, managed name lookup, resource loading, native observers
and rendering are deferred because this increment establishes borrowed access and
policy, not ownership or a graphics runtime. The next connected step is recovering
host/material service boundaries with their callers and actual object layouts.
The module remains part of a mixed image and does not build without original data.

## Reproduce and edit

Use configured recovery Python through the repository shared claim/run workflow:

```powershell
python decomp/experiments/gui-cursor-scalars/verify.py
python decomp/experiments/gui-cursor-scalars/edit_demo.py
```

The verifier compiles all eight real bodies with the pinned Delphi7, checks full
MAP/CFG/native ownership and address replay, then runs corruption refusals and
real-source fixtures. Local compiler products, MAP/logs and full proofs are retained
under `.local/gui-cursor-scalars/proof-archive`; generated binaries stay out of Git.

The edit demonstration builds complete baseline and edited images. It changes
`Value<>CursorIndex` to `Value>=CursorIndex`: lower indices are ignored and equal
indices refresh again. Exactly the branch byte at `005A6B66` changes (`74` to `7C`).
Both policies run the scalar fixture and the recovered refresh/callback sequence.
The baseline image must retain the pinned full-file SHA256. See the experiment's
`edit-demo.json` for evidence; the user's production source retains the baseline.

The source fixtures cover 102 scalar calls and 76 connected catalog/refresh calls,
including 64 combinations of absent/present host/catalog, icon/resource mode,
enabled state, ID hit/miss and resource presence. They check actual D7 layouts,
signed narrowing, integer-to-Single rounding, callback order, duplicate/empty
catalogs, scalar forwarding and unrelated-byte preservation. Host, visibility,
material and size services are explicit models. Full mapped EXEs, PE entry, native
allocation/destruction, user input and rendering are **not executed** by this test.
These are source CPU fixtures plus exact linking, not an in-game behavior claim.

On this host, short canonical cache paths restored unchanged asset88 compilation
after Delphi exited `0xC0000005` in the longer cache directory. A copied unchanged
source set reproduced success before the full build. Compiler, flags, old sources,
checkers and security settings were unchanged. Set `validation_cache` in the local
recovery configuration to an owned short absolute directory when reproducing this
host-specific path issue; retain the old cache and all diagnostic evidence.

`pilot-proof.json` remains the earlier three-body standalone record with no source
credit. Final evidence is separate; that historical record is not rewritten.
