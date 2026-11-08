# XGroup contact-table production

This source increment writes contact tables consumed by
[the cached-query API](../pascal-group-contacts-73/README.md). The selected producer
bodies alone are installed through `project.json`. Compiler boundary facades,
fixture service dispatch, source VMTs and global storage are never installed or
counted as recovered source. Do not use the fixture callbacks as production APIs.

The selected family is three bodies /922 unique indexed and owned bytes: enemy
producer390, nested player visitor360 and friend producer172. Two existing20-byte
count methods are freshly proved zero-credit aliases and are not installed twice.
The24432-byte group-state updater is outside this increment.

## Enemy contact API

`TGroupView.RebuildEnemies(MaxDistance: Single)` compares its cached timestamp with
the retained native clock. On a different timestamp it clears the enemy table,
visits each discovered enemy player's group collection, and retains active groups
with positive unit counts and distance <= the limit. It appends four lanes in order:
borrowed group handle, raw Single distance bits, own quarter, other quarter. Quarter
bytes are zero-extended to a full lane. The first strictly closer contact updates
the cached minimum index. Equal distances retain the first minimum.

The timestamp is copied after processing, including empty results. A second call
at the same clock value skips all services even if the distance limit changes.
An empty result preserves the old minimum index; callers must check the count.
No new allocation/free or exception rollback policy is introduced.

`RebuildFriends(MaxDistance: Single)` uses the separate friend timestamp/table and
minimum index. It first visits the owner's player, then discovered allied players.
It excludes Self, retains discovery order and preserves duplicates from overlapping
collections. Its nested `AddPlayer` captures the parent frame through the compiler's
static link. It is independently MAP/CFG bounded and proved as360 bytes, but must
never be called as a standalone API. Its inclusive threshold stays unchanged in
the enemy-threshold edit demonstration.

## Borrowed layouts and native boundaries

| View | Proven source prefix | Relevant fields |
| --- | ---: | --- |
| `TGroupView` | 324 bytes | Active48; enemy/friend tables280/284; minimum indices288/292; timestamps296/304; forwarded geometry Single320 |
| `TBufferView` | 16 bytes | data8, lane count12; virtual Clear slot72; direct native Add |
| `TPlayerView` | 52 bytes | opaque group collection pointer48 |
| `TGroupListView` | pointer-only receiver | native Count and GetGroup calls; no owning layout claim |
| `TClockView` | 232 bytes | Double clock value at224 |

The owner is native TXGroup (VMT0x7AF634), with owning extent432. Buffer/player/list
native class identities are not established. These are borrowed ABI facades:
never construct, allocate, copy, finalize or free their native objects, and never
install their source VMTs. Padding virtual slots are compiler layout scaffolding,
not recovered native methods or usable API. A four-byte untagged `TDistanceLane`
preserves the Single bits used by native lane storage; ordinary alignment matters
for the baseline proof. A packed local overlay produces different stack offsets.

The global cell0x8FC414 initially refers to native variable0x8FA508. It is a retained
reference cell with HIGHLOW relocation; source clock storage is not installed.
Native clock initialization and lifetime remain native. The Single at owner320
is forwarded unchanged to both directional quarter calls; its broader geometric
meaning is not established by the producer proof.

Native boundaries include player lookup and discovery, group collection access,
unit counts, geometry/distance/quarter calculations, Clear/Add allocation and native
owning lifetime. The source fixture uses explicit service models. Full-image tests
execute installed producer bytes with enumerated native service entry callbacks,
an owned receiver Clear callback and a redirected owned clock cell. They do not
establish actual native geometry, collection allocation, natural game frames,
concurrent mutation, exception unwinding or installed-game behavior.

## Editing and verification

From a configured task worktree:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/group-producer-74/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/group-producer-74/edit_demo.py --cache LOCAL_CACHE
```

The first command freshly compiles real types, proves complete bodies and named
native bindings, rejects corrupt evidence and runs owned-buffer scenarios. The
second changes the enemy distance threshold from inclusive to strict in Pascal,
builds complete baseline/edited EXEs, checks exactly one changed byte0x7B21C8,
and checks the expected table contents from both images. Installed source entries
are not replaced. The baseline full EXE must match the pinned original SHA.

Behavior scope is bounded, stable owned buffers, nonnegative collection counts,
finite distances/clock and explicit service returns. Invalid pointers, count
overflow, nonfinite values, native ownership and arbitrary edits need separate
proofs/oracles. Baseline byte identity alone does not validate those scenarios.
