# Source revision: the literals '' (System LoadResourceModule) and 'Count' (XCliff) as literals

No byte credit. Two accepted rows move into one revision layer whose sources write the two pool literals as the
original sources do (wave 14 POOL17, COORDINATOR 2026-12-08); see
[the unit README](../../recovered/pascal-game-template-bodies-LiteralRevisions-20261208/README.md):

| VA | Bytes | Revised layer (rows kept) | Symbol | Change |
| --- | ---: | --- | --- | --- |
| 0x4071B0 | 578 | game-template-bodies-83-20261123 | GB004071B0.sub_004071B0 | `RegQueryValueEx(Key, '', ...)`: the empty PChar literal instead of `@dep_00407430` (a `Char` variable standing for the native literal) |
| 0x8509EC | 1,645 | game-template-bodies-115-20261123 | GB008509EC.TCl.sub_008509EC | `dep_008FA8C4[J] + 'Count'`: the shortstring literal instead of the typed constant `dep_0085106C: string[5] = 'Count'` |

The two dep_* constructs are gone; the compile now places '' (#0, at 0x407430) and 'Count' (05 'Count', at
0x85106C) in the bodies' own literal pools as natively. The builder is the OSWObjectsLines revision's (round 236's
builder chain), unchanged except for the names; verify.py is that revision's with COUNT/BYTES 2/2223. Targets: the
two bodies' boundaries of rounds 83 and 115 without the two removed dep_ names.

Dry build: 2 fn / 2,223 B full_pascal_exact. Binding of the literal references: 0x4071B0+212 -> 0x407430
(data_ref post_body_pool), 0x8509EC+249 -> 0x85106C (pchar binding). The literal bytes themselves are owned by
[compiled-literal-pools-12-20261208](../compiled-literal-pools-12-20261208/README.md) (12 B). Behaviour and
source-edit tests: pending.
