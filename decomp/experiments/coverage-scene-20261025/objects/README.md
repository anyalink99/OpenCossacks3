# Scene object transform state — second bounded batch

**4 additional complete Pascal bodies / 298 new indexed bytes**:

| Native entry | Pascal operation | Bytes |
| --- | --- | ---: |
| `004C9DA0` | `MarkTransformDirty` | 65 |
| `004C9DF0` | `SetStateFlag4` | 63 |
| `004C9E38` | `SetStateFlag5` | 49 |
| `004C9F24` | `RebuildLocalMatrix` | 121 |

Together with the first batch this lane adds **23 bodies / 857 indexed bytes**.
The child getter at `004C9D70` remains rejected and excluded (31 bytes).
Its attempted sources/proofs remain in earlier rounds; no partial credit is used.

`TSceneObjectView` is a borrowed partial class view. Its matrix is at `+$38`,
state flags at `+$3C`, coordinate objects at `+$44/48/4C/50`, transform dirty flags
at `+$54`, and borrowed child list at `+$60`. Child-list items/count are at
`+$08/0C`. Native owners retain all objects, matrices, coordinate objects, lists
and item buffers. Do not construct/free native instances through this view,
replace their VMT, or mutate the graph during traversal. The engine's child
relationship must remain acyclic and its pointers alive for the recursive call.

Dirty propagation adds bits 1 and 2 using the original mask byte `06` at
`004C9DE4`. It still visits descendants when the parent already has those bits;
only the redundant flag write is skipped. The mask is an explicit native global
boundary and earns no source byte credit. Flag setters preserve their observed
update/notification order and avoid work when their bit is unchanged. The product
meaning of state bits 4/5 is not asserted by their names.

`RebuildLocalMatrix` tests dirty bit 0, obtains a basis vector through the native
query, builds three scaled basis rows and a position row, then clears bit 0 and
sets bits 1/2. Basis calculation, vector math and state notification remain named
native helper boundaries. No allocation, destruction or full scene subsystem is
recovered by this increment.

The standalone fixture owns its test objects and child-list records. Nine checks
cover propagation through an already-dirty parent, preservation of unrelated
flags, changed-state propagation, and the unchanged-state fast path. It does not
execute native math/notification helpers or test renderer/object lifetime.

`pass03/report.json` is the accepted frozen proof; DLL/MAP/compiler log and
earlier refusals are archived. `archive.json` pins working and Git blob bytes.
The fresh verifier recompiles all four bodies and reruns the CPU fixture in a
new `.local` directory, without a game process.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/coverage-scene-20261025/objects/integrate.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/coverage-scene-20261025/objects/verify.py
```

The nested source directory `recovered/pascal-coverage-scene/objects` has a
separate compiler carrier/layer. The integration script replaces only its own
layer and preserves the first scene layer and other agents' layers. Only these
four proved bodies are installed; helper placeholders and anchors are excluded.
