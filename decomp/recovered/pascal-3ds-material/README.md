# 3DS materials and CPU texture state

Batch50 installs45 complete Pascal bodies:6,040 full bytes,5,619 in the fixed
index and421 independently owned table/handler/continuation bytes outside it.
The exact installation list is the `3ds-material-50` layer in
[project.json](../project.json), reproduced by the [fresh verifier](../../experiments/3ds-material-50/verify.py).

`C3MaterialPacket` supplies `InitBitmap`, `InitMaterial`, `ReadPercentageChunk`,
`GetBitmapChunk` and `ReadMatEntryChunk`. The material reader handles colors,
percentage properties, flags, all16 map/mask destinations, procedural data and
automatic reflection settings. It preserves the original handling of unknown
chunks and ignored XDATA. Existing C3Types3DS records are reused unchanged:
TBitmap3DS is120 bytes and TMaterial3DS is2,020 bytes.

Initialize a fresh output record. The original initializers use FillChar and
must not overwrite live managed strings or owned buffers. A material owns its
result strings and transferred procedural buffers; the reader detaches each
procedural buffer from its chunk before releasing that chunk's payload wrapper.
Free those buffers once, then finalize the result strings. Source, database and
chunk nodes remain borrowed. The original raw chunk-release behavior from
batch48, including its managed-string limitations, is preserved. These routines
do not establish hostile-input safety or repair the native lifetime policy.

The nested material helper at0054EFE4 is now installed. The already installed
batch49 importer naturally calls that address with Self captured at parent
EBP-4. The source `TMaterialResolver.Resolve` wrapper is fixture-only; its frame
is checked against the original parent. The helper resolves a material by name,
creates a library entry when needed, converts colors/shininess and optionally
requests an image. Only ETexture is suppressed when IgnoreMissingTextures is
set; other errors propagate. Native allocation, naming policy, codecs and
rendering remain boundaries.

`C3MaterialNative` also supplies the proved color/face setters, texture dirty
flags, filter and mipmap state, coordinate Assign delegates, texture lookup,
library Add/hash/name lookup and Requested propagation. Behavior follows the
modified game: color/face setters do not invent historical GLScene notifications,
and zero shininess is changed to one when the setter changes its value.
Name lookup is case-sensitive and marks a matching entry Requested.
Native RTTI defines four one-byte texture modes0..3. The historical tmAdd
entry is absent from the game and is excluded from both source and edit profile.

Class declarations preserve checked extents, managed-string offsets and call
slots. Source VMTs, managed descriptors, constructors, fixture naming/image/vector
models, ShowError and notification models are not installed or credited.
The200-byte mesh and56-byte library prefixes are borrowed views of larger native
objects; they grant no native owning allocation/copy/free authority. CPU fixtures
allocate their own source objects and explicitly release their contents.
SetDisabled, lazy coordinate getters and the remaining provisional candidates
stay native; their source implementations are explicitly uninstalled models.

The supported demonstrated edit changes the import helper from tmModulate to
tmBlend. The separate strict typed-except profile accepts that enum immediate
while fixing captures, FS registrations, exception table, GC cleanup, all other
non-address bytes and address identities. Other changes need a fresh proof and
behavior validation; fixed-slot functions cannot grow or shrink.

```powershell
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/3ds-material-50/verify.py
python decomp/experiments/3ds-material-50/edit_demo.py
```

Use the configured core interpreter and guarded recovery run/validate workflow
from CONTRIBUTING. The source-edit demonstration builds the whole baseline and
edited EXEs, verifies exactly one changed byte at0054F170 (1 to2), then executes
7,374 revised owned CPU assertions. No game or Steam process is launched.
Fixtures test all16 bitmap destinations,15 procedural ownership transfers,
256 tiling flag combinations, color precedence, percentages, defaults, errors,
state/Assign delegates and typed exception behavior. Predecoded chunks and native
services are explicit models. Natural assets, real image codecs, rendering,
native object lifetime and allocation-failure behavior remain unverified.
