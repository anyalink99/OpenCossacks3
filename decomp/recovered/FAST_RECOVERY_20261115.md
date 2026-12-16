# Fast Exact Recovery — November 15, 2026

Current target — 50% of the fixed index while preserving byte-exact matching.
The run concluded at the nearest checkpoint per the November 16 directive.
Total: 9,912 proved Pascal bodies and 1,022,143 / 2,997,258 = 34.102603113%.
476,486 indexed bytes remain to reach the 50% threshold. Further recovery is paused;
incomplete candidates are not included in coverage.

## Integrated Scope

- `fast-library-97`, `fast-library-100`: vector list operations.
- `fast-track-101`: camera track point serialization and indices.
- `fast-script-98`, `98b`–`98g`, `98i`–`98m`: PFX links, effect creation/deletion,
  emitter fields, visibility grid, distance propagation, coordinate lookup, and
  recursive pattern grid filling.
- `fast-engine-99`–`106`: spatial callbacks, group geometry, trajectories,
  intersections, transforms, and selective passability checks.

Each layer is registered in `project.json`; its sources and API/ownership description
live in the corresponding `pascal-fast-*` directory, and its full proof and
reproducible verifier live in `../experiments/fast-*`. The master ledger is
`../../recovery/accepted.json`. Unresolved dependencies, original VMTs, live globals,
native allocations, and engine calls are listed in layer documentation and remain
external boundaries. Borrowed views do not authorize creating or destroying native
owning objects.

- `fast-sysutils-106`, `fast-classes-103`: 26 + 129 bodies from official SysUtils/Classes.
- `official-vcl-107`, `fast-vcl-109`: 236 + 191 bodies from original Controls,
  Graphics, Forms, StdCtrls, ExtCtrls, Dialogs, and ComCtrls. Original copyright headers
  and `.pas` files are preserved; ASM, DCU, empty, and ambiguous bodies are excluded.

## Continuation After the First Publication

`28586cb` was published to upstream `main` at 30.388274883% coverage. Following it,
original Math/StrUtils, additional VCL methods, typed globals for
MultiMon/Screen/Application/SysLocale, menus, image lists, actions, buttons, and Tnt
Unicode 2.3.0 were added; game batches continue terrain editing, spatial selection, and
object lists. Exact layer lists and counters come from the ledger; no duplicate credit
is granted for ABI bindings.

Tnt is sourced from the public mirror `rofl0r/TntUnicode`, commit
`56395c8bda4eeb33561fcaca3176ffb523627683`. Original files and license terms are
preserved in `pascal-fast-tnt-112`; this is a separate provenance from the official
Delphi 7 image.

## Continuation After `1f10e80`

Added 693 bodies / 53,520 indexed bytes across 19 new layers: Delphi 7
Classes/SysUtils/TypInfo, Grids and other VCL units, SynEdit, Tnt Unicode/UTF7, JPEG
Pascal wrappers, Indy, and GLScene skeleton/mesh lists. `GetInterface` was recovered
from Pascal with exact compiler layout. ASM, DCU, and IJG OBJ remain dependencies only,
with no source credit. New GUIDEs document remaining native APIs, data, and ownership.
Each batch already passed its own fresh compilation and strict proof. The combined
publication does not re-execute them: it verifies immutability of pinned inputs and the
current full EXE.

## What Was Verified

For each new body, fresh Pascal compilation, MAP, full CFG, ABI bindings, independent
native bounds, and exact replay of original bytes are recorded. The combined full EXE
at published checkpoint `28586cb` (27 new layers, 723 bodies / 48,210 indexed bytes)
matched the original: 5,768,048 bytes, SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
This is the proof for the published checkpoint; newer layers have fresh individual
proofs and pass the combined build before the next push.

Historical full validation, new behavior/edit fixtures, and game launches were not
executed under the current directive. These layers are not declared finished subsystems.
To publish the current combined checkpoint, one cached full `baseline95` and
`ledger --check` are executed on the exact committed HEAD in a separate validation
snapshot. That bounded command set is recorded by a real guarded receipt; it is not a
certificate of full historical `validation95`. Checks of new bodies were already run in
working clones and preserved in immutable proofs.

## Delphi 7 Sources

Calibration uses the official Delphi 7 Enterprise image:
https://altd.embarcadero.com/download/delphi/d7/english/ent/delphi_7_ent_en.iso

Size 680,765,440 bytes, SHA-256
`6c7c2b2fd7d6832dae84600c1d1fc63fee8992b015a47d3d08fc3d8165454ce0`.
RTL/VCL sources were extracted; the installer was not run. The archiver reported
`Incorrect big-endian headers`; the needed files extracted cleanly and compile.
Calibration or structural similarity grants no source credit: only fully proved Pascal
bodies are counted. ASM, DCU, and empty identities are excluded. Accepted sources
preserve original copyright notices and provenance.
