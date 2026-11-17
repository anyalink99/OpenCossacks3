# XGroup recovery boundary

`XGroup` is the native group and group-collection unit. Its `TXGroup` instances
are 432 bytes and hold formation, actor/member lists, state machine, position,
direction, actions, tracks, time and flags. `TXGroups` is a 28-byte
`Classes.TCollection` descendant. The Pascal declarations in this increment
are partial borrowed views of those native objects. They do not authorize
allocation, copying as owners, or destruction.

## Installed source in this local increment

| Layer | Methods | Unique code bytes | Main API |
| --- | ---: | ---: | --- |
| [State and formation](../pascal-xgroup-20261116/README.md) | 12 | 399 | State access, name, collecting state, current/target positions |
| [Direction and lists](../pascal-xgroup-extra-20261116/README.md) | 6 | 285 | Delay, list clearing, direction history, collecting index |
| [Members and commands](../pascal-xgroup-ops-20261116/README.md) | 8 | 471 | Add/clear members, rebuild commands, state execution |
| [Collection access](../pascal-xgroup-collection-20261116/README.md) | 3 | 91 | GroupAt, AddGroup, ExecuteTick |
| [Member removal](../pascal-xgroup-remove-20261116/README.md) | 1 | 221 | Remove member and update all references and counts |
| [Actions](../pascal-xgroup-actions-20261116/README.md) | 2 | 89 | Add and remove action |
| [Scalar and count](../pascal-xgroup-tail-20261116/README.md) | 2 | 51 | Signed scalar and member-count accessor |
| **Total** | **34** | **1 607** | Fresh strict Pascal/MAP/CFG/ABI/relocation/replay proofs |

The new member-removal source supplies a native call boundary used by the
member-clear source and earlier accepted group functions. Already accepted
helpers are linked by their VA without another byte of source credit. The
Delphi 7 `Classes` and `System` units are unchanged dependencies.

The working index v2 currently shows 62 589 known indexed XGroup bytes in
the selected native unit region. With this local increment, 17 437 of those
bytes have accepted or locally proved source; 45 152 remain without source
proof. This is a bounded index inventory, not a completeness statement for
the unit: outside-index code, proposed boundaries, data, metadata and
initialization still need separate ownership and source evidence.

## Ownership and remaining native dependencies

The source owns its local unmanaged vectors and temporary scalars; callers
own output vectors and AnsiString destinations. Native code still owns group
objects, members, action and track lists, collection items, VMTs, construction,
destruction, managed fields, formation and history storage. Native player,
world, state machine, geometry and path helpers remain explicit call
boundaries. Those boundaries were retained because their independent source
and lifetime contracts were outside this exact byte-preserving increment.

Failed limited probes are recorded in the experiment `abi.json` files.
They include action lookup, track operations, active-count update, width and
height, rotation, and formation-column centers. The collection constructor
needs exception-frame proof; nested walkability code needs captured-stack ABI
inspection. Large geometry, path, visibility and collision bodies are still
open. Next source work should establish their ownership and ABI, then add
fresh batches without weakening any checker or counting aliases and stubs.

## Reproduce a source edit

Edit only an installed method in one of the seven Pascal units. Recompile and
run its fresh verifier under a VA claim, update that layer's proof and source
pin, then pack/check the manifest and refresh the ledger. Use the canonical
cache and the combined validation command in `CONTRIBUTING.md` to build the
complete EXE and compare every byte to the pinned baseline. A behavioral edit
requires an edited full EXE and an owned game/runtime fixture that exercises
the changed path, with asset and process ownership recorded. The seven fresh
source proofs and the combined full EXE checkpoint for all seven layers have
passed at local source commit `8e5f7c60`. An edited-image behavior run remains
pending.

This is an increment to the mixed build. The XGroup subsystem is not complete,
and the project still depends on fragments of the original EXE.
