# Save/replay tail increment (batch37)

25 complete editable Pascal bodies are installed in `recovered/project.json`:
1,306 new indexed bytes +14 independently owned constant-finally bytes =1,320 full
native bytes. The fixed denominator stays2,997,258. This is a shipped dependency
increment, not closure of the save/replay/map formats.

`C3SaveTail` exposes word/flag packing; composite/camera refresh setters and target
queries; pool/scenario/replay/environment item lookup; terrain tile fallback;
library writing; track-list and decal section reading. `C3TailTerrain.TDataTail`
writes dimensions, the inclusive height lattice,24-byte tiles and13-byte cells.
It clears each cell dirty flag before writing that cell, including a failed write.
`C3TailDescriptors` restores Variant constant assignment and the40-byte variable
constructor with an8-byte by-value Point and the original bit4/tag convention.

The nine setter/query entries are persistence dependencies; no unrelated topology
work is included. Native TargetY reads world Z; TargetZ reads world Y. Refresh is
the original virtual slotA0. Same-value scalar setters still refresh where the
original does; conditional setters preserve their original guard.

## Ownership and boundaries

Engine objects, partial class views, lists, coordinates and terrain column arrays
are borrowed. Do not allocate, copy or free them as native owning records. CPU
fixtures allocate separate compiled stand-ins only. `TStreamArg` is a4-byte
copyable borrowed stream handle; `TBinaryArg` is a1-byte Boolean ABI value. Neither
owns its referent. All stream handles retain the original register/stack width.

The variable constructor has the full40-byte native allocation layout. The64-byte
constant owns an AnsiString at+1C and a Variant at+30, plus its inherited name at+4.
Native VMTs and managed descriptors remain in the engine. The library document
factory binds the original16-byte TOSWParserEx constructor/VMT, while the source
TParserDocument declaration is only a borrowed call view. Its fixture VMT and all
native/model facades are excluded from installation and coverage. Failed library
writes retain the original absence of a cleanup finally; no new rollback is added.

Retained calls have complete frozen indexed-span preimages; stock helpers have normalized full MAP-span comparisons; six Variant helpers
have matching complete indexed ABI spans. Native VarToLStr has a different RTL
implementation and remains an explicitly pinned native call boundary. Data globals and the default
24-byte tile have explicit pins. These are boundary evidence, not recovered helper
source. The constructor bound checker is a new narrow adapter: exact12-byte frame,
two MOVSD Point copies, saved Boolean, named allocation runtimes, exact FS unlink
and RET20. Existing bounds/address/CFG/SEH checkers remain unchanged.

## Verification and supported edits

From the repository root, under the active shared claim:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-37/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-37/edit_demo.py --storage C:/cossacks-deep/w
python decomp/experiments/save-replay-37/validate_short.py --claim CLAIM --storage C:/cossacks-deep/w
```

`SaveTailProbe.dpr` is a compile-only retention carrier: never load its DLL.
`SaveTailChecks.dpr` runs131,172 owned CPU assertions and21 explicit model calls.
It covers all25 entries, exhaustive small packers, setter refresh gates, axis
mapping, item bounds, negative/empty/multiple section counts, exact61-byte terrain
output, dirty state after an injected write failure, Variant conversion failures,
constructor flags/Point and real managed data cleanup. Library writing is tested
only through its retained constructor failure boundary; successful document output
and natural engine/map/save/replay execution are not established by these fixtures.

The controlled source edit changes terrain dirty=False to True, rebuilds a full
EXE with exactly one byte changed, then runs revised CPU goldens against output and
failure state. Fixed-slot edits must keep instruction boundaries and proved
external bindings; growing/general API changes require the separate placement path.

## What remains

The original48-position inventory contains four excluded retained entries:
stock uppercase0040BE54, Min0043A13C, Max0043A1F4 and empty SetSize0089CC80.
They provide72 indexed bytes and zero new source credit. Of the44 eligible game
bodies, this increment closes25;19 candidates /5,915 indexed bytes remain.
`remaining-scope.json` records the exact inventory and dispositions.

Next priority: packet raw read/stream load, OSW set/path/document selectors,
profile save/replay/custom listings and schema loading; then player construction,
saving, collection loading, reference resolution and machine-value writing.
Single-except production integration remains pending even though a local packet
candidate matched; it is neither installed nor counted here. After the known tail,
a root-to-dependency audit must still establish the actual supported format scope.

The batch37 clean-validation driver reuses the original guarded protocol and
owned-storage driver, but names its detached checkout v-UUIDhex. The former
validation-UUID name makes the descriptor dependency path133 characters in this
clone, beyond the125-character D7 source envelope. A pinned method hash and an AST
comparison prove that only this directory-name expression changes: all claim,
ledger, clean-tree, mandatory commands, freshness and receipt checks are retained.
Use clean validation from a long task-worktree path; direct mixed build assumes
a short project path. No compiler or game behavior checks are bypassed.
