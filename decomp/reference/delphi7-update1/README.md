# Delphi 7.1 Update Sources

50 Delphi 7 Enterprise `.pas` source files modified by the official 7.1 update, plus
`readme_upd1.txt` from the update. Paths match the [Delphi 7 snapshot](../delphi7/README.md).
Files absent here are unchanged by the update: take them from the Delphi 7 snapshot.

- `Source/Rtl/Sys/System.pas`, `SysInit.pas`, `SysUtils.pas`, `Variants.pas` — runtime.
- `Source/Rtl/Common/ComServ.pas`, `IniFiles.pas`, `Registry.pas`.
- `Source/Vcl/` — Forms, Graphics, Menus, StdCtrls, ComCtrls, AxCtrls, Printers, ValEdit, and database units.
- `Source/Clx/` — CLX units.

The snapshot was produced by [tools/delphi71_update.py](../../../tools/delphi71_update.py) applying deltas
from the official installer to the Delphi 7 snapshot. Hashes of all files are pinned in [manifest.json](manifest.json);
provenance and measurements are described in [tools/Delphi71](../../recovered/tools/Delphi71/README.md).
Do not edit the snapshot: copy files into a separate directory for experiments. It is not wired
into `recovered/project.json` and adds no coverage credit by itself.

Reproducing RTL 7.1 code requires more than the sources: they must be built with the 7.1 compiler.
The same System.pas compiled with compiler 7.0 produces 7.0 code.
