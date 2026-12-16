# Numeric Script APIs and Group Formation Geometry — Stage 60

Installed into the main `recovered/project.json`: **94 complete bodies / 5,558 unique
indexed bytes**: 88 numeric script APIs and six real group geometry functions. Editable
source and a verified pipeline through the full EXE and owned CPU fixtures are
available for this scope. The script engine and group movement remain open.

`NumericAPI.pas` preserves the original clear script entry names. The complete list of
signatures, native addresses, default values, and borrowed fields is in
[api.json](../../experiments/script-numeric-60/api.json). Object scale and direction,
group coordinates, numeric GUI/map/user parameters, time, terrain/FOW, and two
coordinate queries use the confirmed 32-bit `stdcall` ABI. Some functions preserve an
undefined result when the native owner is missing: in particular, the 12 corner
component getters require an existing group and must not be given a previously absent
default value. Row-center wrappers preserve their original zero result when the group
is missing.

`GroupGeometry.pas` provides the following kernels using the `register` convention:

| Function | Native Entry | Full Body, Bytes |
| --- | --- | ---: |
| `TopLeft` | `007BE1C0` | 232 |
| `TopRight` | `007BE2AC` | 232 |
| `BottomLeft` | `007BE398` | 232 |
| `BottomRight` | `007BE484` | 232 |
| `FirstRowCenter` | `007B40C4` | 334 |
| `LastRowCenter` | `007B4218` | 334 |

Corners normalize the primary direction when `DirectionCount > 0`, otherwise the
fallback direction; rotate it by `±pi/2` and apply half-width/half-depth with
independent scales relative to group position. Row centers always take the primary
direction and preserve a zero half-width before interpolating two points. Keeping these
seemingly redundant operations preserves original rounding and service call order. Six
vector primitives have explicit address bindings; their carrier declarations and models
earn no new coverage.

| Dependency | Address | Installed Implementation Before Stage 60 |
| --- | --- | --- |
| `Add` | `004A2338` | Existing `set0` layer, inline asm |
| `Subtract` | `004A2504` | Existing `set0` layer, inline asm |
| `Scale` | `004A368C` | Existing `set0` layer, inline asm |
| `Lerp` | `004A2C00` | Accepted Pascal, `set12` layer |
| `RotateY` | `004A3C30` | Accepted Pascal, `set12` layer |
| `Normalize` | `004A3308` | Retained native implementation |

The older ledger classifies three `set0` inline-asm implementations as Pascal. This is
an identified classification debt in the original baseline; a separate audit should
quantify its scope and establish a new cache epoch. Stage 60 does not alter old
accounting or frozen evidence and takes no new coverage for these dependencies. All 94
new bodies are written without inline asm.

The names `NumericNative` / native boundary denote binding to original addresses, not a
claim that every target lacks Pascal. Getters `007101F0`/`007101F8`/`00710220`/
`00710228`/`00710248` are already in `set5`; `00739BF8`/`007E5FA8` are in the
previously accepted `set48`. The main EXE reuses those accepted bodies. This stage's
CPU fixture separately and explicitly substitutes service models, including vector
dependencies, so it does not prove execution of their real implementations.

## ABI and Ownership

`TVector3` is exactly 12 bytes. The native receiver is passed in `EAX`, and the
record-result address in `EDX`. Replacing that return value with a procedure taking an
ordinary output pointer alters caller code and is rejected. `MapGetAngleByAxisX/Z` push
the three float arguments of the final query onto the stack before computing the
receiver; the intermediate terrain getter does not consume those arguments.
`GetTrackNodeDistFactorByHandle` explicitly preserves a call whose result is discarded.

Packed prefixes `TGroup` (332 bytes) and `TFormation` (76 bytes) are borrowed views,
not full owning sizes of native objects. Accessible fields (hex offsets): formation
pointer `14`, position `48`, primary direction `54`, fallback `70`, scales `88`/`8C`,
and signed count `148`. Sums of signed formation fields `3C`/`40` and `44`/`48` give
half-width and half-depth. `Left`/`Right`/`Front`/`Back` are local descriptive names,
not claims of recovering original field names. `NumericViews` and individual borrowed
prefixes likewise document only proved offsets and widths.

Do not allocate, copy, initialize/finalize, or free native objects via these views:
ownership stays with the caller/engine. Owned fixtures use raw buffers only. Aborting
bodies in `NumericNative` and vector primitives, source VMTs, and models are neither
installed nor credited. Declarations document the boundary ABI used, without recovering
owning classes or the VM.

## Reproduction and Edit

From the repository root with an active owned claim:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/script-numeric-60/verify.py
python tools/recovery.py run --claim CLAIM -- python tools/recovery_fast.py build --cache LOCAL_CACHE
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/script-numeric-60/edit_demo.py --cache LOCAL_CACHE
```

The full baseline EXE must match the pinned original byte-for-byte. The demonstration
edit changes only `TopLeft`: `DirectionCount > 0` to `DirectionCount >= 0`. In the full
EXE, exactly one `JLE` opcode becomes `JL`; at zero count this corner uses the primary
direction. Updated CPU expectations check the modified branch, all six kernels, and all
88 APIs. Behavior for positive/negative counts and the policy of the other corners
remain unchanged. Other edits, body growth, or lifetime/layout/constant changes require
their own link and behavioral proofs; this demonstration proves the stated branch edit.
The edit is verified on valid non-zero vectors in owned fixtures; its applicability to
natural in-game group states requires native verification.

39,189 owned CPU assertions exercise all installed bodies, layout, normal signed
counts/dimensions, asymmetric formations, varied scales, non-zero 3D directions,
defined missing-owner defaults, and chained float ABIs. 572 negative cases reject
corrupted code/proof/MAP/return/relocation, CFG/SEH violations, ABI errors, and
serialized PE corruption. Full Pascal/MAP/CFG/relocation proof is separated from CPU
models. Native math/services are represented by explicit uninstalled models. Original
VM, game frames, rendering, native allocation/lifetime, special floats, zero vectors,
and size-sum overflow are not tested.

## Next Scope

A 100–200 KB frontier was surveyed; this smaller cohesive slice was completed without
crediting non-matching drafts. The exact [frontier](../../experiments/script-numeric-60/frontier.json)
records the outcome. The next related slice covers first/last column centers
`007B436C`/`007B4414`, paired script wrappers with `var x/z`, neighboring
bounds/direction helpers and setters, followed by a separate movement/update contract.
Large methods `00755F30`/`007B7D4C`/`007829A4` remain native. This stage does not close
the entire group or numeric script subsystem.
