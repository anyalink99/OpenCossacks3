# XGroup cached contact queries

`GroupContacts73.pas` supplies 23 newly recovered methods/functions (1,479 unique
indexed and owned bytes) in `recovered/project.json`. `FriendHandle` is a freshly
proved source alias of an already installed 47-byte method: no second installation
or coverage credit. This increment reads existing contact tables; it does not
implement the complete XGroup subsystem.

## API and layout

| API | Behavior |
| --- | --- |
| `EnemyCount`, `FriendCount` | Signed lane count divided by four |
| `Enemy/FriendHandle`, `Distance`, `Quarter`, `OtherQuarter` | Read one contact; native upper-bound fallback is nil, 3.4e38 or zero |
| `MinEnemy/FriendDistance`, `MinEnemy/FriendHandle` | Read the cached index; do not recompute a minimum |
| `CountEnemies/FriendsInQuarter` | Count contacts with distance <= limit and matching quarter |
| `NearestEnemy/Friend`, `NearestEnemy/FriendInQuarter` | Return the first nearest qualifying index, or -1 |
| `ExistsEnemy/Friend`, `ExistsEnemy/FriendInQuarter` | Stop at the first qualifying contact |

`TGroupView` is a borrowed 296-byte prefix of native `TXGroup` (VMT 0x7AF634,
native owning extent 432). Its enemy/friend buffer pointers are at offsets
280/284; cached minimum indices are at 288/292. Never construct, copy, dispose
or free a native owner through this view, and never install its source VMT.
Native parent construction, collection membership, lifetime and mutation remain
native boundaries.

`TContactBufferView` is a borrowed 16-byte prefix, not an owning buffer type.
Its data pointer/count are at offsets 8/12. Four four-byte lanes form a contact:
handle at 0, Single distance at 4, own quarter byte at 8, other quarter byte at
12. `TContactLane` is an untagged variant overlay. A handle is opaque and borrowed;
queries never dereference it. High bytes of quarter lanes do not participate.

Callers must supply live, stable buffers and valid pointers. The tested contract
uses nonnegative indices and lane counts divisible by four, finite distances,
and nonnegative cached indices. Except for `FriendHandle`, these native methods
do not independently reject negative indices. This source preserves that behavior.
It does not establish safety for malformed counts, pointer lifetime, overflow,
concurrent mutation, negative indices or NaNs/infinities.

## Editing and verification

From a configured task worktree, execute through the shared recovery claim:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/group-contacts-73/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/group-contacts-73/edit_demo.py --cache LOCAL_CACHE
```

The first command freshly compiles all actual types and bodies, checks complete
MAP/CFG/relocation proofs and corruption refusals, and runs the independent owned
buffer oracle. The second reproduces a baseline complete EXE and a Pascal edit:
only `FriendDistance`'s out-of-range default changes from 3.4e38 to 3.3e38.
Exactly three full-image bytes change (0x7B25D7..0x7B25D9); both images execute all
23 new bodies and the existing handle helper from owned relocated images.
All ten selectors also check stack/FS and four nonvolatile registers. No native
entry patches or service models are used. PE entry/game execution, native contact
production and owning lifetime are not tested.

The compiler is sensitive to expression structure. Combined short-circuit `and`
predicates match the native selectors; nested `if` produces different register
allocation. Likewise `cachedIndex < Count` matches the cached minimum wrappers.
A freshly compiled nested-if negative must be rejected by the unchanged strict
checker; register renaming is never normalized. These constraints describe the
baseline proof. Changed semantics require the normal edit proof and an explicit
behavior oracle; baseline identity alone does not verify arbitrary edits.
