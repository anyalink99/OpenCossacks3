# Delphi 7.1 Update (Compiler 7.0.8.1)

Complete Delphi 7 Enterprise installation with official Update 7.1: `bin` and `lib`
from [tools/Delphi7](../Delphi7) with update deltas applied. The Delphi 7.0 directory
is untouched; each layer selects its compiler via its `compiler`, `compiler_sha256`,
`compiler_support`, `libraries`, and `library_directory` fields.

## Provenance and Reproduction

Official installer `d7_ent_upd1_1.exe` (11,447,151 bytes, SHA-256
`e346b45ecbb967a798fa4542a617f359b227dca2fcc11dafe9170a5d1f0c91f4`) from the
[Embarcadero download page](https://altd.embarcadero.com/devsupport/delphi/d7/update1r2/Delphi_71_Ent_Update_Inline/d7_ent_upd1_1.exe).
The installer was not executed. [tools/delphi71_update.py](../../../../tools/delphi71_update.py)
performs the following:

1. decodes the InstallShield stream and extracts `Delphi 7 Update 1 Enterprise.msp`;
2. extracts the 7-Zip cabinet `PCW_CAB_Family1`;
3. applies PA19 deltas via system `mspatcha.dll` to the repository's Delphi 7.0 files.

The update modifies 9 `bin` files (including `DCC32.EXE` and `DCC70.DLL` 7.0.8.1) and
30 DCUs in `lib`, including `System`, `SysUtils`, `Variants`, `Forms`, `Graphics`,
`Menus`, `StdCtrls`, `ComCtrls`, `IniFiles`, and `Registry`. The list of modified files
is in the `patched` field of [manifest.json](manifest.json). The remaining 764 files
are copied unchanged — these are DCUs built by compiler 7.0.

```powershell
python tools/delphi71_update.py verify
python tools/delphi71_update.py build --installer d7_ent_upd1_1.exe --out C:\tmp\d71
```

`verify` recomputes hashes of all 806 files and 51 source files against the manifests.
Modified sources live in [decomp/reference/delphi7-update1](../../../reference/delphi7-update1/README.md).

## Measurements (November 30, 2026)

| Test DLL Build (509 System/SysUtils routines from IDR map) | Matches Original |
| --- | ---: |
| Delphi 7.0 DCU | 431 |
| 7.1 source, 7.0 compiler | 428 |
| 7.1 source, 7.0 compiler, `-$O-` | 277 |
| 7.1 source, 7.1 compiler | 483 |
| Delphi 7.1 DCU | 486 |

RTL divergences are explained by 7.1 compiler codegen rather than source edits. For
example, `TObject.ClassType` in 7.1 routes `Result` through a stack slot
(`push ecx … pop edx`). `FmtStr`, `WideFmtStr`,
`TMultiReadExclusiveWriteSynchronizer.BeginRead/BeginWrite`, `LastDelimiter`,
`SysGetMem`/`SysFreeMem`, and `@ValInt64` match only with 7.1. There are no regressions
relative to 7.0.

Across 150 random accepted game layers (2,789 credited bodies), compiler 7.1 emits
different code for 88 bodies, independent of the library. Examples include
`ExtCtrls.TImage.GetPalette` (from a DCU unchanged by the update) and several
reconstructed game bodies with different stack-frame sizes. Therefore, the compiler is
selected by module provenance: updated 7.1 modules use 7.1, others use 7.0. For game
code, each layer's proof confirms the choice.

## Dependencies and Limitations

- Since November 30, `lib` in both sets includes the official VCL resources
  `CONTROLS.RES`, `BUTTONS.RES`, and `EXTDLGS.RES` (all 26 resources appear byte-for-byte
  in the game's `.rsrc`); they had previously been omitted due to `*.res` in
  `decomp/.gitignore`. Units using `Controls`/`Forms`/`Buttons`/`ExtDlgs` now link in
  the round, and `tools/d7_lifter/vcl_res.py` pins these files in each new layer's
  `libraries`.
- Compiler 7.1 also links 7.0 DCUs from this `lib` (the DCU format is shared).
- A simple `out`-record finalization test produces the same order in 7.1 as in 7.0.
  Diverging original sites (`mov edx,[TypeInfo]; lea eax,SR`) are not explained by this
  update.
- 23 `System`/`SysUtils` routines matched none of the builds (some are overloads sharing
  a name).
- Having the compiler grants no source credit. Bodies are counted only via full
  Pascal/MAP/CFG/ABI/replay proof.
