# Camera, scene, script and save archive extensions

This increment installs 84 complete Pascal bodies: 11,779 unique indexed bytes
plus 251 independently bounded cleanup/continuation bytes, 12,030 full bytes within
the requested 15,000-byte batch ceiling. Only entries in the experiment targets
are installed or credited. Unmatched implementations are kept ignored locally;
retained native facade declarations and stock ABI identities earn zero credit.

## API and supported changes

* `C3CameraArchive.TCameraArchive.Load/Save` reads/writes live camera state:
  short name, target/position/direction/up, projection, motion flags and destinations,
  managed properties, opaque blocks and trailing integers. Target wire axes are
  X,Z,Y; position axes are X,Y,Z. Native coordinate setters remain explicit calls.
* `TPresetArchive.Save/Load/ClearPresets` owns camera preset records in the existing
  native list. Its nested serializers preserve all 21 name bytes, individual scalar
  widths, flags and both strings. Load can replace or append, preserves smoothing
  around initial application, and applies the fallback when the incoming count is zero.
* `C3ModuleArchive.TSoundItem.Load/Save` and `TModuleArchive.Load/Save/Add/Prepare/CountSounds`
  expose sound-volume payload IO and child enumeration. The native child factory,
  property implementation, library resolution and audio backend remain native.
* `C3TerrainArchive.TTerrainArchive` supplies Reset/Resize/SetBase/SetFlag/Rebuild
  and Load/Save. `TTerrainRender.Load/Save` covers eight layer payloads. Data loading,
  mesh/normal rebuilding and packed-cell helpers are explicit native boundaries.
  SetBase passes its value to Material.Reload; it is not a no-argument refresh.
* `C3ScriptArchive.TContext` exposes serial-type tables, recursive type equivalence,
  type collection, parser type import/export, SaveTypes and variable Load/Save.
  Missing variables and incompatible/unresolved types consume their declared byte span
  with a seek and native logging. Value-level readers/writers, callbacks, parser
  storage/factories and document input remain native. The native IsArrayType OR
  predicate is preserved, including its unusual acceptance of every byte Kind when
  KindTag is six. Builtins require engine-initialized native globals.
* `C3LibraryArchive.TLibraryArchive` covers globals reset, parser import/export and
  document loading; tiny globals stream adapters are installed. Document saving stays native.
* `C3ScenarioArchive.TScenarioArchive.Load/Save` preserves action class names and
  four native action factories, flags and time. Unknown action names retain baseline
  behavior; no new unknown-payload skipping rule is invented. Pool Save and Find are
  installed; pool loading and individual child payloads remain native.
* `C3ArchiveLookup`, `C3StateHelpers` and `C3FileArchive` expose recovery lookups,
  scalar/light/fog setters, packed-word readers, file-existence callback/archive/disk
  fallback and lens file loading. Native lookup storage, notifications, file opening
  and logging remain declared boundaries.

Supported edits include fog minimums and clamps, projection validation, type
compatibility policy and payload values while retaining the documented native ABI.
Changing wire widths, object layouts, ownership or opaque payload definitions needs
new independent evidence and matching reader/writer proof. The subsystem as a whole
is not declared complete; full player IO and values IO are still native.

## Ownership and native boundaries

Borrowed class prefixes describe existing native objects; do not construct, copy,
resize or free them as owning game objects. Class constants for sound/actions bind
back to the original native VMTs. Source class size checks establish identity and
access shape, not permission to allocate source views in the engine. Factories and
most property methods are native facades, bound by exact addresses and recorded
prefixes. Native globals are pinned as file-backed storage or PE zero-filled virtual
tails; runtime initialization is still performed by the engine.

The exception is the complete owning `CameraPresets.TCameraPreset`: exactly 120
bytes, managed AnsiStrings at offsets 108 and112. Typed New/Dispose in the installed
preset loader/clearer uses this record and independently verified compiler/native RTTI.
It is never replaced by the 117-byte borrowed motion view. Fallback/previous records
belong to the native manager; only list entries are individually disposed. List
storage allocation and mutation remain native TList operations. The fresh camera
contract additionally checked 105 offsets/widths in three existing real-source units.

Stock routines are validated across their complete MAP spans. The Integer IntToStr
MAP entry shares a span with an unnamed adjacent helper; its complete29-byte CFG
is independently bounded and compared instead of treating that neighbor as its body.
It is only a stock ABI boundary and earns no recovered-source credit.

## Reproduce

Follow CONTRIBUTING sync/shared-claim/guarded-run before recovery work:

```
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-08/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/toolchain/c3/camera_contract.py --output .local/camera-contract.json
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/save-replay-08/edit_demo.py --storage C:/cossacks-deep/w
```

The verifier recompiles fresh Pascal/MAP and independently bounds every original
and compiled CFG, replays strict linking, checks the full-byte cap, disjoint intervals,
owning preset RTTI, five borrowed class identities and native/stock ABI dependencies.
It rejects truncated/opcode-changed bodies and a too-small cap (169 negative cases).
All intermediate DLLs, MAPs, DCUs, compiler logs and unmatched drafts remain ignored.

There are 1,095 owned Delphi assertions for preset byte order, managed ownership,
append/clear/fallback and smoothing, live camera roundtrip/axis mapping, numeric
policies, recursive primitive/array compatibility, name/angle lookup and nil-stream
branches. Fixture models for native camera setters/list operations, case comparison
and string framing are opt-in and false by default. They establish the stated wire
and caller behavior, not equivalence of those native backends. Native factories,
audio behavior, script value callbacks, natural game loading and rendered frames
are not tested here. Synthetic Delphi fixture allocations do not authorize creating
borrowed views as native game objects.

The edit demonstration changes TFogView.SetMode14 minimum3 to4 in a fresh owned
copy, builds the complete EXE, permits only its two immediate operand-byte changes,
and reruns the revised owned fixture expectations. It never starts the game or
changes installed assets/profile/mods. Short storage must be initialized by the
repository's guarded validate_short driver before the edit command is used.
