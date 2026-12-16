# Delphi Declarations and Workbench Dependencies on Archive Builds

Three checks use already proven bodies. Fixes for #5 run in the Rust workbench. For #3 and #23, Pascal changes are applied to copies of archive projects before a fresh DLL and MAP build. All figures below apply to re-verification; no additional source credit is awarded.

## #5. Resource Lookup and Switch Order

The old builder substituted the DPR name into `{$R *.res}` of every unit. The source generator selected `O+` on any occurrence and hardcoded R/Q/B/A. Two tests reproduce these cases at the cache and generator boundary. Now `Panel.res` is selected for `Panel.pas`, including when the directive lives in `PanelData.inc` in the same folder. Editing an unrelated `Pilot.res` outside the working directory allows cache reuse, whereas editing the selected resource triggers a rebuild. A nested wildcard in another directory conservatively disables reuse because multi-directory search order is not proven for that case.

Two independent compilations with pinned DCC32 showed the contents of `Panel.res` in RCDATA resource #314. Removing that file failed even when `Pilot.res` was present. When both `PanelData.res` and `Panel.res` were present in the directory, the nested include selected the latter. Compiling with two switch orders produced O/R/Q/B masks of 14 and 1, and aligned record sizes of 5 and 8 bytes. All eight tests of the Rust `compiler` module passed. [Program output and resource contents](compiler-controls.json)

## #3. Order-Preserving Declaration Generation

`recovery.py emit-declaration` emits members from a verified specification in a prescribed order. For the archived TBasicAction, we tested the original declaration, one generated with natural alignment, and a variant with four explicit padding bytes before FOnChange. Actual hashes of Classes.pas differed. Across all three builds, the source lines of two full proofs (52 bytes) and the entire class contract matched—including base class size 84, event fields at offsets 64 and 72, dynamic method index -17, virtual slot 68, and register callback ABI. Swapping FOnExecute and FOnUpdate compiled but failed layout verification against the original. [Specifications](declarations.json) · [Results by mode](action-results.json)

## #23. Single Declaration for Two Consumers

C3TerrainArchive and C3TerrainTypes share three Integer fields and one Boolean in the TCell structure. The full layer list of the installed manifest was checked against paths of both sources. Found four contexts with 84, 54, 25, and 13 bodies. Each used its Delphi profile, DLL/MAP, and strict replay of saved bindings. The tested set contains **176 bodies and 29,313 bytes**. Copies of owned sources are modified only in the selected declarations and, in the separate-unit variant, in its uses clause. No disk image is built.

| Variant | Contexts with full body match | Contexts with valid TCell layout |
| --- | ---: | ---: |
| Original declarations | 4/4 | 4/4 |
| Generated separately in each source | 4/4 | 4/4 |
| Single declaration in a shared INC | 4/4 | 4/4 |
| Single type in a new Pascal unit, both consumers alias it | 0/4 | 4/4 |
| Shared INC with three SmallInt instead of Integer | 1/4 | 0/4 |

The working approach unifies the definition text in one place while preserving local Delphi type identity. A new unit preserved layout but broke pinned bytes or addresses in all four contexts. The opposite case shows up in save-replay-38-closure: its 13 bodies passed even with wrong field widths. Therefore, SizeOf, width, and offset constants for actual fields of each declaration were compiled separately. Original values are 13 bytes, offsets 0/4/8/12, widths 4/4/4/1. The erroneous variant gave 7 bytes, offsets 0/2/4/6, and widths 2/2/2/1. [Per-context reconciliation](terrain-results.json)

## Reproduction

From the repository root, use the recovery Python, configured Windows Rust toolchain, and an active resource claim. Temporary Pascal project directories are created under `.local`. Experiment commands save JSON next to the scripts.

```powershell
$py = (Resolve-Path .local/recovery-venv/Scripts/python.exe).Path
$exp = 'decomp/experiments/archived-declarations-20261119'
& $py tools/recovery.py emit-declaration "$exp/declarations.json" TBasicAction
& $py tools/recovery.py run --claim CLAIM_UUID -- cargo test --manifest-path decomp/Cargo.toml --locked --lib compiler::
& $py tools/recovery.py run --claim CLAIM_UUID -- $py "$exp/compiler_controls.py"
& $py tools/recovery.py run --claim CLAIM_UUID -- $py "$exp/action.py"
& $py tools/recovery.py run --claim CLAIM_UUID -- $py "$exp/terrain.py"
```
