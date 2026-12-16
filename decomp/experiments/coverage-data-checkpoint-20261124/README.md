# Half the EXE from Source

The 24 November 2026 batch added **318,428 physical bytes** relative to `43419b64`. The overall map counted **2,899,859 / 5,768,048 bytes (50.274529616%)**. Region boundaries and ownership proofs are stored in the experiments.

| Installed by the main build | New bytes |
| --- | ---: |
| Five XCover methods and twelve Steam script functions | 556 |
| Steam export names | 16,063 |
| OpenGL and WGL function names | 23,346 |
| Static AnsiStrings from Pascal expressions | 33,555 |
| Delphi class headers and virtual method slots | 110,880 |
| PE HIGHLOW entries for VMT slots, header fields, and Pascal operands | 134,028 |

For code, original Pascal, MAP, CFG, and exact replay are archived. [XCover](../game-template-bodies-XCover-20261124/README.md) · [Steam callbacks](../game-template-bodies-SteamScalars-20261124/README.md).

For data, provenance of names and values, boundaries, placement in the final file, and recovery after input-byte inversion are verified. Steam names are matched against exports of the shipped DLL; OpenGL names against accepted Pascal loaders. Relocation counts and positions are derived from typed fields. Class headers keep named bindings to still-native methods. [Steam](../steamwrap-export-storage-20261124/README.md) · [OpenGL](../opengl-loader-export-storage-20261124/README.md) · [AnsiString](../installed-ansi-literals-20261124/README.md) · [Classes and methods](../composed-vmt-storage-20261124/README.md) · [Relocations](../composed-relocations-20261124/README.md).

From the root of a prepared integrator clone, run the commands below. `$cache` points to the clone's canonical cache, `$storage` to its short working path, and `$claim` to the publication window.

```powershell
$route = 'decomp/experiments/coverage-data-checkpoint-20261124/runner.py'
python tools/checkpoint_prepare.py --runner $route --gates-only
python tools/checkpoint_prepare.py --runner $route --cache $cache --fast-build
python $route validate --claim $claim --storage $storage --cache $cache --workers 4
python tools/recovery.py publish --claim $claim
```

The route uses `checkpoint-speed-2`, verifies the full EXE against the pinned image, ledger, and physical map. Editing a named VMT field was verified on the target EXE. Running the edited game and new behavioral tests for this batch remain a separate stage.
