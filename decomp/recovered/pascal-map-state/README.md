# Paired map, script globals and player state

This production increment installs 37 complete Pascal bodies: 6,036 indexed bytes
and 44 separately proved cleanup bytes outside the unchanged index. Together with
`pascal-replay-codecs`, the current source delivery contains 137 new functions.
The entire save/replay subsystem remains open.

## API and ownership

- `C3MapState.TStateMap.Save/Load`: the native `TXMap` borrowed ABI prefix (144
  bytes, managed strings at +44/+48/+4C/+50). Do not allocate, copy or free a native
  map through this borrowed declaration. `Grid.Rows` and every service/child
  reference are borrowed. Width/height are integers; the +1C scale is **Single**.
  The source loader allocates one complete `TSeasonSet` through the native VMT and
  retains the original normal-exit cleanup and exception behavior.
- `C3SeasonState.TSeasonSet`: complete native `TXSeasonSet` constructor layout,
  136 bytes, managed ANSI name at +4, four borrowed season pointers +8..+14,
  active byte +18, owner +1C, library +20, two four-Single vectors +24/+34.
  Cache, library and owner links do not transfer ownership. Native reset/destruction
  retain responsibility for the season children. Library lookup is case sensitive,
  uses the default when no match exists, and returns the last duplicate match.
- `C3ScriptGlobals.TScriptContext`: borrowed script root prefix. Types/cache,
  variable table, callbacks and library are borrowed. Temporary callback arrays
  contain one unmanaged pointer; compiler cleanup owns the array storage. Native
  dynamic script invocation remains an explicit boundary; it earns no source credit.
- `C3PlayerState.TPlayers`: borrowed player collection. Full and partial writers,
  bounds-checked access, add/delete coordination and friend/enemy access are
  installed. Native factories own player allocation. `Load` and per-player
  serializers remain native; their facade bodies are never installed.

## Wire contracts

`TStateMap.Save` writes `TerrainMapBegin`, width/height, one option byte, raw
Single scale, then each cell's 32-bit tag in row-major order. It writes version 7,
track lists and four reserved bytes, terrain payload, `MergeCameraBegin/End`,
season, decals and index, then `MergeModulesBegin/End`. The modules section has
parser flags/payload, triggers, camera state, camera tracks, module data, ambient,
three machine flags and conditional strings/machine or values payload. GUI state,
selected index +1, count fields, water version 1/payload and `TerrainMapEnd` follow.
Child payload formats stay in their named native or previously recovered methods.

The reader preserves versions 0, 1, 2, 3, 4 and later branches, Int64 stream seeks,
optional camera/modules tags, legacy string handling and fast-mode skips. Missing
initial tags free the temporary season and return. No extra validation, exception
cleanup or stream rollback has been introduced. Short reads keep native behavior.

Season records occupy 257 bytes: the entire 256-byte Delphi ShortString storage
then one active byte. Length clamps at 255; padding after the string is not
initialized by the native writer and is not asserted as zero by fixtures.
`WriteZeros` emits only the positive requested length, including remainder bytes.

Script globals write three Int32 counts (types, library types, variables), then
before-handler, conditional payloads, after-handler. The factory uses the native
class reference/default argument; neither a fixture class nor a stub is installed.

`PlayersBegin/End` full output has header fields, current player, four reserved
bytes, non-transient payload count/data, then friend and enemy indices, and the
player machine. The relationship sections use the native total player count.
Partial output filters by side and writes zero relationship counts per saved
player. These distinctions are intentionally preserved.

## Verification and supported edits

```powershell
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/save-replay-05/verify.py
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/decomp.py mixed build --project recovered
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/save-replay-05/edit_demo.py --project .local/my-state-edit
```

The fresh verifier recompiles real source, checks complete MAP/CFG bodies and
native ownership, script-array/class metadata and full stock ABI spans. It runs
34,857 owned Delphi fixture assertions and 77 negative proof/constructor cases.
Fixtures exercise actual season/scalar/padding/index/script wrapper source;
cache/reset and dynamic script calls use explicit callbacks. They do not establish
native child backend equivalence or natural game loading/playback.

The edit demo changes the invalid selected-index sentinel from -1 to -2 in an
owned project copy, rebuilds the complete EXE, requires exactly one changed operand
byte and runs revised fixture expectations. For long nested worktree paths, add `--storage PATH` pointing to the existing owned
short storage initialized by `object-graph-03/validate_short.py`; failed long-path
copies are preserved.

Same-layout scalar/branch operand edits
are supported by replay proofs. New instructions, addresses or larger bodies need
fresh full proofs; do not patch proof bytes to make an edit pass.

## Remaining work

The player reader `0078FFFC` needs a strict empty-except resume profile. Scene
`0074EE1C/0074F350`, environment `0059E890/0059E674`, per-player payloads
`0078F2F0/0078EF74`, camera child records, terrain reconnect and script
machine/value payloads remain native. Four previously researched byte/register
mismatches (`005B3E84`, `007E5FB4`, `0080CA1C`, `00736774`) and the incremental
packet loader `005B4368` retain zero new source credit. This is a delivered
format increment, not a completed save/replay subsystem.

`C3SaveReaders.TProjectAccess.Map` in the preceding frozen stage is a historical
name for native `00710070`, the **viewer** getter, not a game-map object. New code
uses `TProjectView.Viewer` with the same binding and does not infer map ownership.
