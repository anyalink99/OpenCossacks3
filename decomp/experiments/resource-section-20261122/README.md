# Cossacks 3 Resource Section

Out of the remaining 68,479 bytes, the local build reproduces 68,463 from editable resources. Across the 128,000-byte section, 127,984 bytes (99.9875%) are built from source. File interval `[0x549500, 0x549510)` is still supplied by `opaque.bin`. The original 59,521 bytes of forms and strings retain their prior owners.

| Contents of this batch | Bytes |
|---|---:|
| Color images and masks of two Delphi image lists | 29,910 |
| Main icon | 16,936 |
| `PACKAGEINFO`, list of 471 units with flags and lookup hashes | 6,628 |
| 15 bitmap resources | 6,300 |
| PE directories, resource names, and inter-resource alignment | 4,741 |
| 7 cursors | 2,156 |
| Reserved zeros in 27 string tables | 866 |
| Version info | 684 |
| Cursor and icon groups | 160 |
| Dialog | 82 |
| **Total** | **68,463** |

[Editable resources](../../recovered/source-resource-section/) consist of 35 PNGs and four JSON descriptors. Images were reconstructed from original EXE pixels. Indexed images preserve palettes; cursors and the icon allow editing transparency mask and color separately. In the two form image lists, the original reserved alpha channel is zero, so color is rendered opaque in the working PNG while visibility comes from a separate mask. The PE directory is generated from resource IDs, sizes, and languages. `VERSIONINFO`, dialog, unit metadata, hotspot coordinates, and cell dimensions are editable in JSON. `PACKAGEINFO` metadata describes loaded units and does not contribute unit source code.

## Template Verification

`verify.py` regenerates 41 new NASM inputs without the generator reading reference-binary bytes. The previous 43 blocks remain standard build inputs. Three checks run via standard `decomp.py mixed build` in a separate directory:

1. Inverting the entire section in a copy of real `opaque.bin` yields exactly 16 differences, all matching the `DVCLAL` range.
2. Restoring only those 16 bytes in the corrupted template reproduces the original section under strict checks; with bytes outside the section supplied by the reference binary, the full 5,768,048-byte file matches byte-for-byte.
3. Editing the red channel of the top-left pixel in `icon-1.png` propagates to the built EXE and alters only the byte at file offset `0x544452`.

Under a shared address claim, reproduce with `python decomp/experiments/resource-section-20261122/verify.py`. Initial EXE extraction exists solely to document provenance; `import_resources.py DEST` targets a fresh directory, while rebuilds use the saved sources.

## How to Make an Edit

Copy `decomp/recovered/source-resource-section` into an experiment directory. For example, edit a pixel in `icon-1.png` while preserving dimensions and RGBA format, then run:

```powershell
python decomp/experiments/resource-section-20261122/verify.py --source .local/my-artwork --emit-asm .local/my-resource-asm
```

The output directory must be new. The generator accepts non-interlaced PNGs preserving pixel type, palette, and resource dimensions. Masked images can be edited via their two PNGs independently. In an experimental project copy, install the generated files into `asm` and build with standard `mixed build --allow-changes`. Verification pins resource layout in this EXE; moving or resizing resources requires updating placement and proofs. The trial edit was verified in the built file; game launch and full canonical checkpoint were not run.

## Why 16 Bytes Remain

`RT_RCDATA / DVCLAL / 0`, VA `0x00958300`. The RTL loads this internal resource by name. Pinned Delphi 7 emitted a 16-byte `DVCLAL` in three fresh programs—empty, with `SysUtils`, and with `Forms`—none matching the game's bytes. No reproducible source input for the original build's bytes is currently known, so the template continues to supply them.

[Exact intervals, sources, compiler probes, and substitution results](proof.json) · [RTL DVCLAL read](../../reference/delphi7/Source/Rtl/Sys/SysUtils.pas#L15740)
