# Current Portable Cossacks 3 Project

This is the main verified snapshot for building the entire game. Roles of other
directories: [project layout](../../PROJECT_LAYOUT.md).
`../../decompiled/` contains exploratory pseudocode and does not participate in this
build.

Build from the repository root:

```powershell
python decomp/experiments/fixed-map-bindings-127/mixed.py build --project decomp/recovered
```

Requires Python with `pefile` and `capstone`; the Delphi compiler, DCUs, and NASM are
bundled in this private snapshot. The installed game / reference EXE are not read
during the build. Sources live in `pascal/`, `pascal-primitives*/`, and `asm/`. Which
bodies are actually installed is determined by `project.json`; failed candidates are
never installed.

1,426 Pascal bodies / 95,725 full bytes (92,313 inside the index), plus separately
94 DCU bodies / 4,115 bytes. The [Camera module](CAMERA.md) is included in the main
manifest; its compiler-only boundaries are not installed into the EXE.
[Math transforms](pascal-math-transform/README.md) add complete Pascal bodies for
matrix decomposition, quaternion interpolation, and frustum extraction.
[Additional GLScene math](pascal-glscene-math/README.md) installs 40 new Pascal bodies
from two historical carriers under an explicit whitelist.
[Scene, lists, textures, GLState, and connectivity](pascal-glscene-scene/README.md)
add 93 complete bodies / 3,939 bytes with native boundaries and CPU fixtures.
[Lifecycle and texture boundaries](pascal-glscene-lifecycle/README.md) add 22 more
complete bodies / 2,083 indexed bytes and 43 separately proved finally-tail bytes.
[First GLScene data batch](pascal-glscene-data-01/README.md): 38 complete bodies /
1,968 indexed bytes out of 50 checked addresses. Native/borrowed ownership, VMT
adaptation, and editing limits are documented in the module guide. The remainder is ASM
and pinned opaque blocks, not the full original Delphi source of the game.

[Packet codecs and state sections](pascal-replay-codecs/README.md) add 100 complete
Pascal bodies / 4,296 indexed bytes: typed packet header, string/scalar operations,
replay record loading, packet pool, and paired section serializers with explicit native
boundaries. Verification covers 1,427 owned fixtures, 200 negative mutations, and 13
full ABI spans. This is a bounded verified scope; child payloads and the replay command
dispatcher remain native.

[Replays, saves, and maps](pascal-save-replay/README.md): 60 complete bodies /
4,543 indexed bytes + 172 independently owned handler bytes out of 66 candidates.
Packet primitives, `RecordCustom`, paths, and two container operations are accessible
through explicit borrowed/native boundaries; the complete saved-game graph is not yet
recovered.
[Map IO continuation](pascal-map-io/README.md) adds 11 complete bodies /
4,557 indexed bytes + 130 outside-index bytes: file wrappers, both map writers, replay
splice, `TagObject`, and string/section helpers. 48,258 owned checks cover memory,
callbacks, errors, and offscreen bitmap previews. Out of the original 66 addresses in
that batch, 65 were accepted; in the next stage, the full loader `00714940` was
recovered in [Pascal loader](pascal-map-loader/README.md). Other child serializers
remain native. Edits preserving the layout are supported and tested; this is neither
subsystem completion nor an in-engine save/load check.
[Castle/wall graph](pascal-castle-graph/README.md) installs 60 more complete bodies /
6,881 indexed bytes + 328 outside-index bytes. Collections, paired IO, and reference
resolution are tested on owned graphs; geometry/import and the rest of the map remain
native. Editing the initial name of a new castle passes full EXE and fixture golden
checks.

[Variation import and OSW nodes](pascal-castle-import/README.md): 16 new bodies /
1,980 indexed bytes + 136 outside-index bytes. 70 owned checks verify the property
tree, borrowed references, and file wrapper; native lexer/converters remain explicit
boundaries. Three non-matching candidates stay native with no source credit.

[Preset importer](pascal-castle-presets/README.md): full body `0074A658` /
1,124 indexed bytes + 14 outside-index bytes. 96 owned checks cover nested blocks,
`Parent` paths, placeholders, re-import, and partial changes on exception. Two other
batch candidates stay native with no source credit.

The resulting EXE matches the reference byte-for-byte; report: `build/report.json`.

Preserve the snapshot as a whole: `project.json`, Pascal, ASM, `opaque.bin`, and
`tools/` together form the build inputs. Not every candidate in the directory is
accepted: the manifest decides. Before making new changes, first create a working copy
from the repository root:

```powershell
python decomp/decomp.py batch init --source recovered --project .local/my-work
```

It will be created under `decomp/.local/my-work/`; the verified snapshot should not be
overwritten with unaccepted experiments.

Tooling, limitations, checks, and function size edits:
[../docs/batch-automation.md](../docs/batch-automation.md).
The previous frozen baseline is preserved in `../mixed/`.

For the owner's private repository only; this snapshot does not authorize public
redistribution of the game or the commercial compiler.

[OSW text readers and bidirectional conversions](pascal-osw-codecs/README.md) add 21
complete bodies / 3,165 indexed + 161 outside-index bytes. 165 owned checks verify text
parsing, typed read/write, and castle graph import; binary/external references, native
float helpers, and the engine remain separate boundaries.

[OSW graph](pascal-osw-graph/README.md): 27 complete bodies / 2,831 indexed + 336
outside-index bytes; nodes/ownership, paths, references/cache, and binary reading. 154
owned fixtures and 84 negative checks; copying, extended search, and the external
binary writer remain native.

[OSW search/copy](pascal-osw-search/README.md): 6 complete bodies / 830 indexed + 16
outside-index bytes. Tree copying, extended search, enabled enumerations, and ANSI
character search; 347 owned checks, 22 negative checks, and 13 full stock ABI spans.
The complex native bracket parser, external search, and binary writer remain separate
boundaries.

[OSW indices](pascal-osw-indices/README.md): 3 complete bodies / 1,234 indexed + 49
outside-index bytes. Tokens, brackets/commas, and canonical remainder; 166 owned
checks, 30 negative checks, and 15 full RTL ABIs. Native quote reading is retained; its
diverging D7 model is neither installed nor credited as source.

[Paired map/script/player state](pascal-map-state/README.md): 37 complete bodies / 6,036 indexed + 44 outside-index bytes. Full map read/write, full and partial player writes, season records/selection and script global/callback order are installed. Native children, scene/environment and the player reader remain open. This and the preceding packet/state increment form a 137-function delivery.

[Bounded environment serialization](pascal-environment-state/README.md): 38 complete functions / 9,438 indexed + 98 outside-index = 9,536 full native bytes, within the user cap of 10,000. Calendar, sky/fog, air/wind, cloud/light and container pairs are installed. Owned fixture and native backend boundaries remain explicit.
