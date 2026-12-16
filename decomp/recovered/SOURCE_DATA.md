# Pascal-Sourced Data in the Full Build

## Toolbar Button Table

In `pascal-vcl-142/ComCtrls.pas`, `TToolButton.SetDown` declares
`DownMessage: array[Boolean] of Integer`. Both the stock `decomp.py mixed build` and
the canonical build producer obtain both initial values from that layer's DLL. The MAP
links the table to its address, and the setter instruction confirms a 4-byte width and
boolean-indexed selection. In the native image, the table occupies 8 bytes starting at
address `0x008F39F0`.

Swapping the two constants with `--allow-changes` has been verified on this layer. All
remaining template bytes are protected by SHA-256. In-game behavior verification and a
full EXE with the modified builder are pending.
[Checks and reproduction](../experiments/setdown-mixed-data-20261120/README.md).

## Initial Value of `EPSILON2`

This path eliminates the dependency of the shared `EPSILON2` initial value on four
stored bytes of the original EXE. All other modules are built by the existing strict
mixed builder. This is a small data milestone, **not an independent EXE and not closure
of the math subsystem**.

## Source and Ownership

The declaration `EPSILON2: Single = 1e-30` in `pascal-math-transform/TransformMath.pas`
controls the initial value in the full EXE. Fresh Delphi 7 compiles the real unit; a
typed-address contract checks the type, and the unique MAP DATA symbol determines the
value. It is injected into the build input **before** ASM assembly and Pascal replay.

`source-data.json` describes the single covered region: 4 bytes at VA `008F4BD8`, file
offset `5193176`. Original bytes there are ignored; a hash with that region zeroed out
protects all remaining bytes of `opaque.bin`. File-backed writable DATA, non-overlap
with generated code, and HIGHLOW checks are enforced. No raw binary byte array is used
as a substitute for source code.

The shared mutable slot, address, and references are preserved. Among accepted
functions, it is used by `QuaternionSlerp`, `NormalizeQuaternion`,
`RayCastPlaneIntersect`, and `RayCastTriangleIntersect`. This is not a complete audit
of all game readers/writers; the initial value does not restrict future runtime writes.
In this path, **TransformMath** owns the initial value; the identically named
declaration in `pascal/OSWGeometry.pas` is not a second owner of the slot.

## Build and Modify

After `python tools/recovery.py setup`, from the checkout root:

```powershell
& .\.local\recovery-venv\Scripts\python.exe tools/recovery_data.py
```

The command creates an owned working copy of the project in a temporary directory and
prints the path to `build/cossacks.exe`. Alongside it are `build/report.json`,
`build/source-data.json`, and fresh DLL/MAP/log files. The original checkout is
untouched. For a persistent location, pass `--stage NEW_DIRECTORY`: a new directory
outside the source project. Path length is checked upfront due to Delphi 7 limits.
`C3_SOURCE_DATA_STORAGE` optionally specifies a short local parent for auto-created
directories.

To edit it, change the value of `EPSILON2` in your working copy of
`decomp/recovered/pascal-math-transform/TransformMath.pas`, then run:

```powershell
& .\.local\recovery-venv\Scripts\python.exe tools/recovery_data.py --allow-changes
```

Demonstration edit: `1e-30` → `0.25`. This affects the shared threshold across all
consumers; **this is not a recommendation to change the game's epsilon to 0.25**. Type,
width, and address are fixed. Without `--allow-changes`, source modifications are
rejected. The legacy `decomp.py mixed build` command preserves its earlier behavior and
reads the value from opaque; the older TransformMath guide describes that historical
path. For source-driven data edits, use the new CLI.

## Verification and Open Boundaries

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/source-data-79/verify.py
```

The verifier poisons the original four bytes, builds an exact full baseline EXE, then
edits the Pascal source and builds a second full EXE. The difference is confined to the
four designated bytes. From both images, the real `RayCastPlaneIntersect` is executed
with the real dot-product helper across 24 cases each (covering sign, zero, equality,
and threshold neighborhood), verifying stack/FS and preserved registers. PE entry, the
game, and the renderer are not launched. Installed assets/mods are untouched. Failure
paths are tested for corruption of neighboring data, binding/type mismatch, and
unauthorized source edits. Fresh results: [verifier](../experiments/source-data-79/verify.py).

**Eliminated:** the opaque origin of the initial four bytes of `EPSILON2` in the new
full-build path. **Remaining:** the shared fixed address, other opaque code/data, 17
native helper declarations in TransformMath, RTL/DCU, and PE layout. Empty carrier
helpers are not installed. Some targets are already recovered in other layers; that
does not turn the entire graph into a standalone module.

The next related step is auditing remaining shared math data and closing a concrete
helper graph while preserving x87/ABI and verifying real behavior. Unique coverage does
not increase: **0 new bodies / 0 indexed bytes**.
