# Environment colours: editable native increment

Six Pascal bodies are installed by `../project.json`: RGBA construction, item initialization,
24-hour defaults, cyclic hour access, value-map reading and legacy CSV resource reading.
The complete native class lifetime and renderer are still native boundaries.

`TRGBA8` is a four-byte packed little-endian RGBA value. `TEnvironmentColourItemView`
is a borrowed 92-byte native view, with managed ANSI Name at88; the table is a borrowed
104-byte view, Name at4 and24 item pointers at8. Do not allocate, copy or free game
objects using these view classes. Native constructors/destructors and VMTs are retained.
Field offsets, unaligned FogBack65 and all actual widths are freshly checked by the
source fixture. Instance size alone does not prove owning lifetime.

`Initialise` writes68 typed arguments and preserves item Name. `ResetDefaults` initializes
all24 existing items and clears table Name. `ItemForHour` uses signed modulo24; the
supported caller contract is a nonnegative hour. Items must exist before initialization.

`LoadFromValues` borrows an opaque native value-map. A present four-element RGBA string
replaces a colour; missing/short vectors retain it. Integer fields default0, depth0.8,
scales1. Native resource/conversion declarations in EnvironmentNative are ABI carriers:
their raising bodies are never installed or credited. The native map implementation,
VFS and converter semantics remain boundaries. The source fixture supplies explicit
owned models rather than loading game assets.

`LoadFromResource` takes a resource name, records it on existence, reads at most24 rows,
and supports historical partial CSV rows. Native column27 supplies MoonAmbient alpha
when at least40 columns exist; this apparent historical bug is intentionally preserved.
Late fields default to depth0.8, existing fog/cloud-fog colours and scales1. Missing
resources leave the table unchanged; a nil stream leaves items unchanged. These readers
retain the original normal-path temporary cleanup; exception-safe cleanup of malformed
numeric input is not established. Use well-formed numeric values for supported edits.

Supported edits include hourly RGBA/fog/scalar defaults that preserve the proved body
layout and native references. From the current task worktree, run through the local
sealed launcher and a live claim:

```
python tools/recovery.py run --claim <claim> -- python decomp/experiments/environment-colours-62/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/experiments/environment-colours-62/edit_demo.py
```

Use the local cache launcher described in NEXT_CHAT for actual execution. The edit demo
changes hour0 SkyDomeTop.R255 to254, rebuilds the complete EXE and executes the actual
four-body graph in owned memory. Only the retained LStrClr entry redirects to an explicit
owned callback; selected installed bodies are unchanged. No PE entry, installed game,
assets, engine lifetime, natural frames or rendering are exercised.
