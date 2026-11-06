# Numeric script API and group footprint geometry60

The main `recovered/project.json` installs **94 complete bodies /5,558 unique
indexed bytes**:88 numeric script APIs and six actual group geometry functions.
This increment establishes editable source and a complete-EXE/owned-CPU edit
path. It does not complete scripting, group movement or native engine behavior.

`NumericAPI.pas` exposes the original readable script entry names. The exact
signatures, native entries, defaults and source bodies are inventoried in
[api.json](../../experiments/script-numeric-60/api.json). Object scales and
directions, group coordinates, GUI/map/user floats, timing/terrain/FOW values
and two coordinate queries use the observed32-bit stdcall ABI. Several functions
preserve an undefined result when their native owner is missing; in particular,
the12 group-corner component getters require a valid group. Do not invent a
default for these entries. Row-center wrappers retain their original zero default.

`GroupGeometry.pas` supplies these register-convention kernels:

| Function | Native entry | Complete bytes |
| --- | --- | ---: |
| `TopLeft` | `007BE1C0` |232|
| `TopRight` | `007BE2AC` |232|
| `BottomLeft` | `007BE398` |232|
| `BottomRight` | `007BE484` |232|
| `FirstRowCenter` | `007B40C4` |334|
| `LastRowCenter` | `007B4218` |334|

Corners normalize the primary direction when `DirectionCount>0`, otherwise the
fallback direction; turn it by ±pi/2 and apply half width/depth with independent
scales around the group position. Row centers always use the primary direction
and preserve zero half width before interpolating their two points. Keeping
these apparently redundant original operations preserves finite rounding and
native service evaluation. The six vector primitives remain explicit native
boundaries, with no new source credit for their carrier declarations or models.

## ABI and ownership

`TVector3` is exactly12 bytes. The native receiver enters in EAX and a record
result address in EDX. Treating this result as an ordinary output-pointer
procedure changes caller code and is refused. `MapGetAngleByAxisX/Z` push three
float arguments for the final native query before evaluating its receiver;
the intermediate terrain getter consumes none of those stack arguments.
`GetTrackNodeDistFactorByHandle` preserves a discarded native call explicitly.

The packed `TGroup`332-byte prefix and `TFormation`76-byte prefix are borrowed
views, not the native owning instance sizes. They expose the formation pointer
at14, position48, primary direction54, fallback70, scales88/8C and signed count148
(hex offsets). Formation signed dimensions3C/40 and44/48 contribute their sums
to half width/depth; `Left/Right/Front/Back` are local descriptive names, not a
claim to recovered original field names. `NumericViews` and per-entry borrowed
prefixes similarly expose only proved scalar/pointer offsets and widths.

Never allocate, copy, initialize/finalize or destroy native objects using these
views. The caller/native engine retains their ownership. Owned fixtures use raw
test buffers only. The aborting `NumericNative` and vector primitive bodies,
source VMTs and fixture models are never installed or counted. Their declarations
describe the used boundary ABI; they do not recover a native owning class or VM.

## Reproduce and edit

From the repository root with an active owned claim:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/script-numeric-60/verify.py
python tools/recovery.py run --claim CLAIM -- python tools/recovery_fast.py build --cache LOCAL_CACHE
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/script-numeric-60/edit_demo.py --cache LOCAL_CACHE
```

The baseline complete EXE must match the pinned reference exactly. The edit
witness changes only `TopLeft`'s `DirectionCount>0` to `DirectionCount>=0`.
Exactly one JLE opcode becomes JL in the complete EXE; zero-count groups then
use their primary direction for this corner. Revised owned CPU expectations
exercise the changed branch, all six kernels and all88 numeric API bodies.
Ordinary negative/positive counts and the other corners retain their baseline
policy. Broader edits, body growth, ownership, layout or constant changes need
their own link and behavior evidence; this witness proves the stated branch edit.

39,189 owned CPU assertions cover every installed body, layout offsets/widths,
ordinary signed counts/dimensions, asymmetric formation sizes, non-unit scales,
nonzero3D directions, defined missing-owner defaults and the chained float ABI.
572 negative cases reject altered code/proofs, MAP truncation, early returns,
branch/SEH violations, relocation targets, public/native ABI and serialized PE
corruption. The full Pascal/MAP/CFG/relocation proof remains separate from CPU
models. Native math/services are explicit uninstalled models; the original VM,
game frames, rendering, native allocation/lifetime, exceptional numbers,
zero-vector behavior and overflowing dimension sums are not validated.

## Remaining work

The requested100–200KB frontier was surveyed; this smaller coherent increment
was completed rather than counting unmatched source. See the exact
[frontier](../../experiments/script-numeric-60/frontier.json). The next connected
step is remaining group bounds/direction helpers such as007B436C/007BE570 and
their setters, followed by a separate movement/update contract. Large methods
00755F30/007B7D4C/007829A4 retain native implementation. No claim that the entire
group or numeric script subsystem is complete follows from this increment.
