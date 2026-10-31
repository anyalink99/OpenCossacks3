# Terrain backend and OSW serialization, batch15

This increment installs 28 complete Pascal bodies: 4,119 indexed bytes and
27 independently bounded cleanup bytes, 4,146 full native bytes. It extends the
preceding terrain reconstruction and OSW layers; neither subsystem is complete.

## APIs and behavior

* `C3TerrainDeps` implements mask compatibility/selection/counting, signed integer
  corner vectors and corner masks, seam-template selection, special template
  indices, numeric bounds, floating vector construction, height notifications,
  definition initialization, proxy definition changes and detail bounds/distance.
  `TInt4` is a nonvirtual 16-byte value object; `TMask` is four bytes. Integer
  mask components and floating `TVector4` coordinates have different meanings.
  `FlipCorner` preserves the original undefined result when no supported edge
  matches; callers must supply supported masks. Later matching edges take priority.
* `C3TerrainNodes` supplies the original base/proxy constructor bodies. The base
  constructor delegates component/coordinate allocation to native factories,
  creates five coordinates in native order, allocates/copies the 64-byte matrix,
  and initializes the original flags. Proxy construction adds its original sets.
* `C3TerrainBatches.TCliffBatches.Add` reuses an existing group or creates and
  registers one, prepares main/shadow buckets and preserves callback method pairs.
  Textureless shadow draws retain their original default scale. Native collection
  storage, resource ownership and actual rendering remain external services.
* `C3OSWSerialization` provides one-prefix hex stripping and the legacy GLScene
  UTF-8 decoder. Only one leading `#` or `$` is stripped after trimming. The decoder
  retains its historical permissive UCS behavior, including overlong sequences;
  it is not a modern validating UTF-8 parser. Incomplete input can read beyond its
  logical end, as in the original; fixtures use complete bounded sequences.
* `C3OSWProfiles.TPlayerProfile.Save` writes Nick, Country, ID, Score, States,
  GamesPlayed, GamesWin, LastGame, Info and Pingtime. `LastGame` uses native
  `TimeToStr`, so it contains the time component under the existing locale format.
  `Pingtime` stores `Integer(Round(value * 86400000))`; the field is a Double.
  The native flag writer receives four labels and one byte through an explicitly
  expanded open-array ABI (pointer plus high index). The receiver node must exist.
* `TGUIControl.Save` ignores nil nodes, calls the retained base serializer and
  writes Events, Inherited, Hint and HitMask. Baseline Hint lines use the existing
  semicolon-prefix policy and shared multiline buffer. `TCycleCollection.Read`
  clears through the native service even for nil input. CyclesList mode clears
  options/flags; the other mode merges named option bits and loads `global`.
  Both modes load children under `items` in order, creating entries with index -1.
* `C3OSWErrors` preserves the original `EReadError` type-error format and
  `EFilerException` archive-version error. The version argument is an Integer;
  localized archive text and the original Integer formatter remain native.

## Layout, imports and ownership

All scene/profile/parser classes are borrowed native views. Do not allocate,
copy, resize or destroy real game objects through these declarations. Only proved
method bodies are installed; original VMTs, factories and destructors are retained.
Synthetic fixture stand-ins are allocated separately and never passed to the game.

Known offsets include base matrix +38, node flags +3C, position +44, rotation +70,
draw state +98, proxy options +A8; profile states +18, LastGame +28 and Pingtime +38;
GUI events +170, inherited name +178 and hint +17C; cycle options +50 and mode +51.
Byte/set and managed-string widths are preserved. Native list access requires a
valid index. Partial factory views are not owning allocation-size contracts:
native coordinates and render LOD groups are each 48 bytes, regardless of the
smaller source fixture declarations. Different borrowed draw views must not be
interchanged merely because they share an offset.

Imported class slots, initial vectors/matrix, UTF-8 tables, flag labels and resource
records refer to retained native storage. Treat these imports as read-only in
game code. Their source carrier variables are assigned only by owned fixtures.
Changing a carrier variable or table does not install new game data automatically.
AnsiString/WideString lifetime and the original native allocator/BSTR resize
services are retained. Model bodies and their VMTs are never installed or counted.
`C3TerrainOSWModels.Enabled` defaults to False.

## Verification and supported edits

The proof rebuilds real Pascal/MAP, bounds full compiler/native CFGs, checks all
link fields and literal data, audits stock ABI spans, imported globals/class
identities and mutation rejection tests. Existing body/link checkers are unchanged.
The separate matrix-constructor bounds profile recognizes exactly one `F3 A5`
copy inside the existing checked constructor/FS-unlink envelope.

Owned fixtures exercise masks/templates, detail bounds, explicit height-event
invocation, definition/batch/constructor order, full non-surrogate BMP values,
4,096 supplementary Unicode samples, legacy encoding cases, profile/GUI writing,
cycle modes and exception formats. Graphics callback pairs are inspected but the
native render callbacks are not invoked. Natural game loading, rendered output,
network profile exchange and replay execution remain untested.

Supported edits include these policies while preserving native layout and ABI.
Changing serialized keys, imported tables or schemas needs separate data/link
evidence; such edits are not demonstrated by this increment.
`edit_demo.py` changes GUI Hint prefix True to False in an owned source copy,
rebuilds the complete EXE, checks the single changed byte at `0086A521` and runs
revised owned OSW-tree expectations. This is separate from the unchanged baseline
build, whose entire EXE must still match the reference.

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-15/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-15/edit_demo.py --storage C:/cossacks-deep/w
```

Short storage is initialized by the owned validation driver. DLL/DCU/MAP products,
compiler logs, timing rows and failed source variants stay outside Git.

## Remaining boundaries and provenance

Six attempted kernels still lack a complete byte match: pattern lookup `008505D0`,
water attachment `0080FC44`, parent path `00895D70`, generic set writer `00898178`,
document selector `00899F88` and pool getter `0089CDE0`. Their drafts are not shipped.
The new profile/GUI serializers call the retained generic set writer explicitly.
The larger script value loader `0070B54C` additionally needs separate work on
embedded case-table CFG/link evidence. Stock min/max/uppercase identities earn no
new source credit. See the experiment's `retained-native.json`.

The decoder and filer-error semantics were cross-checked against the already
versioned GLScene [PersistentClasses.pas](../pascal-glscene-data-01/common/PersistentClasses.pas).
That file retains the original project notices and the Mike Lischke attribution.
Its hash is included in verifier inputs; no new library binaries are committed.
