# Scene coordinate primitives, 25 October 2026

First batch: **19 new complete Pascal bodies / 559 indexed bytes**. All bytes
are new relative to accepted ledger at `6569b6c`; the fixed index denominator
remains 2,997,258 bytes. No game processes or installed assets are used.

`pass05/report.json` contains the strict full-body native/MAP/CFG proofs;
`evidence/` preserves pinned native instructions, independent indexed chunks,
preflight results and decompilation from the existing analyzed Ghidra project.
Earlier source proposals and refusals remain in `pass01` through `pass04`.
`Rotate` at `00890B6C` remains rejected because the emitted register allocation
differs; its 31 bytes are **not** counted or installed. Native mathematical
helpers are explicit bindings and earn no additional source credit.

The deliverable source is `recovered/pascal-coverage-scene/ScenePrimitives.pas`.
`TTransformView` is a borrowed view of an existing engine coordinate object,
not an owning class for allocating native objects. Its coordinate kind is at
`+$18`, XYZW storage at `+$1C` and virtual change notification at VMT `+$10`.
Never instantiate/free an engine object through this partial class, replace its
VMT, or copy the whole object as a record. Native owners retain object lifetime;
the unchanged virtual callback propagates coordinate changes to that owner.

| API family | Behavior and native boundary |
| --- | --- |
| `Translate`, `TranslateAffine` | Add XYZ and preserve W; notify once |
| `AddScaled`, `SubtractScaled` | Pass coordinates, source vector and local Single factor to the original vector helper, then notify |
| `Normalize`, `Negate`, `Scale` | Native vector math remains explicit; notification is restored Pascal |
| `LengthValue`, `MaxComponent` | Return a Single from the explicit native vector query; no mutation/notification |
| `SetXYZZeroW`, `SetXYZW`, `SetPoint`, `SetAffine` | Set coordinate data through the declared native helper and notify |
| `AssignVector` | Copy XYZW; kind 0 forces W=1, kind 1 forces W=0, other kinds preserve copied W; notify |
| `SetComponent` | Set one component and notify; caller must supply index 0..3 |
| `*WithoutNotification`, `ReadXYZ` | Explicit quiet setters/readers; no allocation or ownership transfer |

The compiler carrier's placeholder helper bodies, virtual reservations, new VMT
and `RetainMethods` anchor are excluded from the install list. Only the 19 fully
proved bodies from `layer.json` replace native code. `integrate.py` adds or
replaces only this layer and preserves all other project layers. The shared
manifest/ledger are integrated and committed by the coordinating agent.

`Fixtures.dpr` uses its own heap-allocated fixture subclass, not native game
objects. It checks XYZ translation/W preservation, kind-dependent W assignment,
component writes, callback sender identity and exact notification count. Native
math/helper behavior and real engine object lifetime are not exercised there.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/coverage-scene-20261025/integrate.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/coverage-scene-20261025/verify.py
```

The verifier checks working and Git blob hashes from the archive, replays all
frozen proofs, recompiles the same source into a fresh `.local` workspace and
runs the standalone CPU fixtures. Scoped `-text` attributes preserve raw source,
DLL, MAP, log and proof bytes across checkouts. Baseline integration must remain
byte-exact; edits require a fresh proof/build and appropriate behavior checks.
