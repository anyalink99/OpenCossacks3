# Delphi 7 Enterprise Sources

Reference snapshot of all sources previously extracted from the official English
Delphi 7 Enterprise image: **794 files / 28,954,499 bytes**, including 695 `.pas` files.
The `Source` tree is preserved in full, with original names, encodings, line
endings, copyright notices, include files, forms, and resources. Three shipped
`.obj` files are retained as accompanying dependencies; they are not recovered sources.
The ISO itself and installer are not included in this directory.

## Where to look

- `Source/Rtl/Sys/System.pas` — runtime and base types.
- `Source/Rtl/Sys/SysUtils.pas` — system utility functions.
- `Source/Rtl/Common/Classes.pas` — classes, streams, collections.
- `Source/Vcl/Controls.pas`, `Graphics.pas`, `Forms.pas` — VCL.
- Remaining directories: Clx, Decision Cube, Indy, Internet, IntraWeb,
  Property Editors, Samples, Soap, ToolsAPI, WebMidas, WebSnap, Xml.

For agents: look up the needed unit here first; do not re-download the image.
For experiments, copy needed files into a separate working directory; keep this
snapshot unchanged. It is not wired into `recovered/project.json` and adds no
coverage credit by itself. Function acceptance still requires a strict
Pascal/MAP/CFG/ABI/replay proof.

## Provenance

[Official image](https://altd.embarcadero.com/download/delphi/d7/english/ent/delphi_7_ent_en.iso).
ISO size: 680,765,440 bytes. SHA-256:
`6c7c2b2fd7d6832dae84600c1d1fc63fee8992b015a47d3d08fc3d8165454ce0`.

[manifest.json](manifest.json) lists all extracted files, sizes, and SHA-256 hashes.
[license.txt](license.txt) is preserved from the image.
During initial extraction, the archiver reported `Incorrect big-endian headers`;
the snapshot records the obtained files rather than claiming completeness of the
entire distribution. The installer was not run. For this archive, contents and
exact copying were verified; a fresh full-set compilation was not performed.
