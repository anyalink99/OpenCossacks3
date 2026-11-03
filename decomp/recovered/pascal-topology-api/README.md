# Topology game/script API

All61 Topology-prefixed entries from006B6460 through006B7C7C are complete editable
Pascal:6,115 indexed/full native bytes, no outside-index addition. This connects
the already recovered storage, search, planner and geometry implementations to
the game's public topology entry points. It does not recover the entire scripting
engine or the complete game-save format.

The API includes creation/build/update, object/group path registration,
TopologyGetPath/TopologyGetPathExt, priority/radius/buffer settings, cell/zone/
track/connection/neighbour queries, region and weighted searches, collision
contours and TopologySaveToFile/TopologyLoadFromFile. Every public entry is stdcall;
parameter order/widths and floating returns follow the native stack ABI.

## Types and ownership

The existing C3TopologyStorage declarations supply the84-byte topology storage,
100-byte zones and exact managed arrays. The topology factory's original VMT,
full allocation size and all inherited managed slots are checked structurally.
Compiled factory references bind to the original native class self-reference;
no fixture VMT, model implementation or placeholder is installed.

Current/scene/context/pool/flag-context and WeightView classes are borrowed prefix
views. Their names describe the API's observed roles, not complete native class
definitions. Never allocate, copy or finalize native objects through these views.
Synthetic CPU counterparts are explicitly model-only. WeightView interprets the
bits at zone+34 as Single; it does not numerically convert the legacy Integer view.

Each expression walks Current.Scene.Context.Pool again, as the original does.
The getter is not cached. Most APIs require valid intermediate context pointers;
only the final topology pointer is guarded. Create and Recalc additionally guard
the pool pointer. Creation overwrites the topology field without freeing an old
instance: callers must establish the appropriate creation/lifetime preconditions.
The original constructor remains a retained native boundary.

TopologyGetPathExt owns its AnsiString value for the duration of its finally frame.
It reads context flags as an unsigned byte, passes an eight-entry string open
array (data pointer plus High=7) to the original lookup, then forwards the selected
flags to the complete planner. File names are const AnsiString arguments; the
file wrappers delegate to existing recovered geometry save/load methods. This
does not establish a natural game-file save/load scenario.

## Original edge and failure contracts

Defaults differ deliberately: some missing-topology getters return zero, others
minus one. Output coordinates/extents are initialized only as the original does.
GetZoneIndexByArrayIndices and GetZonesPath do not initialize their return value
when topology is absent; callers must not consume that result in that state.

Zone validation uses floating comparisons against High; weighted searches use the
original integer predicate. Coordinates use the native floor helper. Region update
uses floating half dimensions, while coordinate lookups use Integer div2. Query
fixtures establish bounded, finite coordinates/indices; alternate FPU modes,
large integer-to-Single precision loss and malformed contexts are unverified.

GetZonesPath clears flags only through High-1, then marks the target. The old flag
of the last zone can survive. Contour generation saves/restores the context angle
only on normal return. Its automatic finally always finalizes the temporary
managed track array; a contour exception leaves the modified angle. No rollback
or added nil/bounds handling is implied by this recovery.

## Proof, edit and behavior

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-36/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-36/edit_demo.py --storage C:/cossacks-deep/w
```

TopologyAPIProbe is a compile-only MAP host and must never be loaded. Only the61
complete bodies are whitelisted. The verifier reproduces the entire unchanged
batch35 chain, using the original complete-body CFG/address/finally checkers.
Factory/managed-layout mutations, full native preimages and truncated/corrupted
proofs must be rejected. The fixed index denominator and old frozen reports remain
unchanged.

The owned edit demonstration rejects column zero in the array-index API instead
of accepting it. It rebuilds a complete EXE, requires exactly one JL-to-JLE opcode
byte change and runs revised CPU goldens. Supported edits preserve the pinned
instruction layout/reference set; grown bodies require separate placement proof.

415 assertions /67 CPU scenarios /862 model calls invoke all61 source entries.
They cover offsets, defaults, property pairs, real accepted setters and storage,
matrix/element strides, invalid indices, positive/negative coordinate conversion,
retained-call arguments, repeated Current lookup, object/group handles, string
reference balance on success/exception, legacy goal flags, constructor failure
assignment and managed contour cleanup/failure side effects.

Current context, handle resolution, original constructor, flags lookup and
geometry/search/file services have explicit models or prior accepted source.
Natural script dispatch, threading, rendering, native constructor failure and
game/map/save/replay execution remain unverified. This is a shipped API increment,
not completion of the larger movement or persistence subsystem.
