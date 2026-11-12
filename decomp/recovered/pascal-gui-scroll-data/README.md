# Source-owned scrollbar comparison zero

This additive full-build route generates the four-byte positive `Single` zero at
native VA `005A8D18` from `ScrollBounds.ScrollComparisonZero`, compiled by the pinned
Delphi 7. The two accepted scalar scrollbar bodies remain unchanged. Their native
read-only literal equality proof remains in force. No code coverage is added.

The value is a semantic zero used by the setter's comparisons, not a configurable
minimum: assignments also use x87 zero instructions. Nonzero values, negative
zero and a different type are rejected. This avoids giving a misleading API for
changing only half of the clamping policy.

## Build and supported edits

Activate the configured recovery environment, sync and use the current shared
claim. From the checkout root:

```powershell
python decomp/experiments/gui-scroll-data/build.py --stage .local/scroll-build-01
```

The stage must be new, short and outside `decomp/recovered`. It retains the full
`build/cossacks.exe`, `build/report.json`, generated-data reports, real DLL/MAPs
and compiler logs. The source project is not modified. For existing supported
Pascal edits, including the scalar module's orientation-policy demonstration:

```powershell
python decomp/experiments/gui-scroll-data/build.py --stage .local/scroll-edit-01 --allow-changes
```

Both this scrollbar literal and the existing `TransformMath.EPSILON2` initial
value come from Pascal in this route. Legacy `decomp.py mixed build` and
`tools/recovery_data.py` retain their historical behavior; they do not remove the
scrollbar literal dependency. Use the new command for this increment.

## Ownership and build boundary

The destination is immutable storage in the native CODE section, file offset
`001A8118`, inside the existing ASM opaque directive. The frontend discards both
original scalar payloads before checking the remaining opaque image. It checks
the file-backed section, native offset, relocation exclusion, exact ASM owner
and non-overlap with every accepted function. A typed-address probe and unique
compiler MAP DATA symbol identify four bytes emitted by the real unit. Its
initializer is written into the owned stage before ASM assembly and Pascal
replay. There is no final-EXE patch or new array of original payload bytes.

The original ASM source and strict builders/checkers are unchanged. The old
EPSILON2 frontend is composed rather than replaced. The main project and accepted
function accounting remain unchanged; this is a source-data development route.

The storage address, borrowed 660-byte scrollbar view, native lookup, factories,
lifetime, input/events and rendering remain native boundaries. Never allocate,
copy or free a native scrollbar through the borrowed scalar view. Other code,
tables and initialization still depend on the mixed image; this is not an
independent executable or a completed GUI subsystem.

## Evidence and next runtime step

The [fresh verifier](../../experiments/gui-scroll-data/README.md) poisons both
original data slots, regenerates an exact full baseline, builds the axis-policy
edit and executes the accepted independent scalar fixture against both full
images. Six negative checks cover neighboring bytes, ASM changes, type drift,
unauthorized source changes, a nonzero initializer and probe tampering.

The separate owned x86 graphics preflight observed Microsoft GDI Generic,
OpenGL 1.1, with no multitexture, shader or framebuffer entry points on the current
host. No game process or real scrollbar input/rendering was tested. The provided
asset source was read only; no installed files, mods or profile were changed.

The remaining runtime step needs a graphics-capable host, a complete owned asset
snapshot, copied mutable configuration/profile and an owned game PID. Construct
or locate a real native scrollbar through its owning GUI path, apply input on the
window thread, read the resulting position and observe scrolling. The scalar CPU
fixture and graphics preflight do not satisfy that scenario. Do not mark it done
until those observations exist.
