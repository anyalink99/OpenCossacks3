# ds* / TDS*: Script Compiler Identification

Started October 25, verified October 27, 2026. Actor: **Niotid**;
claim `793ee733-f95f-40f3-83ec-c3e7d592b793`, resource `ds-engine-identification`.
This work excludes GLScene recovery, which is claimed by another contributor.

**Mechanism established: an embedded `ds`/`TDS`-family Pascal compiler with an
`x64_` backend generating x86 machine code and preparing an executable buffer.
Author, vendor, original version, and upstream source of this exact engine have
not yet been found.**
The legacy expansion "DWS = DelphiWebScript" is not confirmed. Internal names
alone do not warrant declaring the engine an in-house GSC creation.

## Evidence from the EXE

All data is pinned to SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
`fingerprint.json` records 28 unit names, 28 `TDS*` and nine `TX64*` classes,
parents, sizes, VMTs, method addresses, 899 verified constant `AnsiString`s
in the search window, and machine instructions for selected regions.

| Layer | Native indicators |
| --- | --- |
| Parsing | `dsPasTokenizer`, `dsSyntax`; `TDSPasTokenizer` inherits `TDSTokenizer` |
| Object model | `dsBase`, `dsTypeArray`, `dsTypeString`, `dsTypeClass`, `dsUnit`, `dsProgram` |
| Compilation | `dsCompiler` / `TDSCompiler`, `dsManager` / `TDSManager`, `dsMessages` |
| Code generation | `x64_Instruction`, `x64_Command`, `x64_ModRm`, `x64_Sib`, `x64_Prefixes`, `x64_Registers` |
| Linking | `x64_Linker` / `TX64_Linker`, `x64_InstrStream` / `TX64_InstrStream` |
| Integration | `TDSList` inherits `TPersistentObjectList` from the persistence layer under study |

The keyword table includes `args`, `global`, `debug`, `packed`, `record`,
`class`, `constructor`, and `destructor`. Identifier `x64 Compiler` resides
at VA `0052F5E4`, returned by `TDSCompiler` VMT `+1C` (`0052F5C8`).
This is an internal name, not an authorship or version string. Prefix `x64_` does
not imply a 64-bit target architecture: the EXE is PE32/IA-32, and inspected
instruction descriptions use `gr_8`/`gr_16`/`gr_32` and x87.

Connected path verified via direct `CALL` instructions in machine code:

| Native VA | Observed role and links |
| --- | --- |
| 00534F30 | `TDSManager` VMT `+4C` creates Pascal tokenizer and `TDSCompiler`; calls `005301BC` |
| 005301BC | Finalizes compilation, calls `0052E7BC` with distinct linker error messages |
| 0052E7BC | Creates `TX64_InstrStream` via `0052D984`, runs passes, calls `0052E2F0` |
| 0052E2F0 | Encodes instructions via `0052DA48`, runs finalization pass `0052DE34`, returns buffer and size |
| 0051F8A8 | Buffer installer, `TDSProgram` VMT `+54`; calls `0051F140` and `0051F148` |
| 0051F140 | Returns `0x40`, `PAGE_EXECUTE_READWRITE` |
| 0051F148 | `GetCurrentProcess` → `FlushInstructionCache` → `VirtualProtect` on the supplied buffer |

Role labels are analytical descriptions, not recovered original method names.
Ghidra signatures and occasional misnamed RTL functions are not ABI proof.
`verify.py` re-verifies **13 `CALL` links**, the VMT slot, Win32 imports,
`0x40` protection, input hashes, and the entire saved fingerprint.

The installer stores buffer pointer at `+4C`, size at `+5C`, prior protection
at `+54`, and flag at `+58`. These are observations for future ownership analysis,
**not a ready call SDK or owning record**. Buffer-ownership lifecycle and
parameterized call contracts are not yet recovered.

Native `EvaluateCode` (`006C4A0C`) and internal wrapper `TXDMScript` are studied
separately from the core. Historical "DWS-native" names/comments in Ghidra do not
establish library provenance. Raw RPC replies are archived in `rpc/`.
Decompiling an address inside a function may return its enclosing entry—check
`result.address`, not just the output filename.

## Source Search and Comparison

Pinned source archives were compared; SHAs/commits, provenance, and licenses are
listed in `candidates.lock.json`. `candidate-comparison.json` stores the SHA of
every inspected Pascal/include file.

| Candidate | Pascal/include files | Class names | Unit names | Matches against game's 37 classes / 28 units |
| --- | ---: | ---: | ---: | --- |
| DScript/CryScript, commit `80db6f1`, 2013 | 13 | 28 | 13 | 0 / 0 |
| RemObjects Pascal Script, commit `f94aa66`, 2026 | 108 | 298 | 84 | 0 / 0 |
| DelphiWebScript II 2.0, September 7, 2003 | 143 | 646 | 134 | 0 / 0 |

None of the engine's eight rare markers appeared in these archives either. This is
a lexical comparison including comments and forward declarations; it does not rule
out a heavily reworked ancestor or full API rename. A modern RemObjects snapshot
does not replace checking historical releases. A [D7 probe](../library-survey-20261016/README.md)
is already archived for DWS II: 1,037 linked symbols, only boilerplate 1–10-byte matches.

**The official Dream Scripter demo was also checked.** Dream Company's archived
page describes native compilation and shipping source to registered users. On
October 25, follow-up pages returned HTTP 429; after a multi-day pause on
October 27, the download page became reachable and `scrdemo.zip` was fetched
from a September 19, 2000 snapshot. Full implementation sources were not obtained.

`ScrDemo.exe` is packed with UPX 0.94. Absence of names in the packed EXE was not
used as negative evidence. Official UPX 4.2.4 unpacked the PE32 without running
the demo. Hashes of the archive, both EXEs, and tool are pinned in
`inspect_dream.py` / `dream-demo.json`; these are download-time SHAs, not a claim
of verifying a separate digital signature on the tool.

An independent VMT scanner recognized 740 demo classes and cross-checked all 37
game classes against the earlier metadata parser. The demo contains `TDCScripter`,
`THalCompiler`, and `TExprParser`, but none of the game's rare core names. Only
one name overlaps:

| Class | Dream Scripter demo | Cossacks |
| --- | --- | --- |
| `TDSUnit` | 40 bytes, parent `TObject` | 56 bytes, parent `TDSTypeBase` |

This is **not a direct match to the tested distribution**. Descent from another
version or a heavily modified Dream Scripter remains unexcluded. Historical
`paxScript` was announced by its author as an interpreter; its source
implementation was not compared in this study.

Searches for rare names, error messages, and sources are logged in
`source-search.json`, including GitHub metadata-search limits, Sourcegraph,
initial HTTP 429 from grep.app/Wayback, and unavailability of the original DOU
thread. Negative search results do not prove sources do not exist. Our own
almanac and its published copies are excluded as independent corroboration since
they repeat the old DWS claim.

## Verification and Reproduction

From the root of a configured checkout, under an active shared claim:

```powershell
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/script-engine-20261025/verify.py
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/script-engine-20261025/compare_candidates.py --archives .local/source-lookup --fetch --verify
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/script-engine-20261025/verify.py --archives .local/source-lookup
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/script-engine-20261025/inspect_dream.py --directory .local/source-lookup --fetch --verify
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/script-engine-20261025/verify.py --archives .local/source-lookup --dream-directory .local/source-lookup
```

The first command requires neither Ghidra nor network: it checks fresh EXE
bytes/metadata, the saved source report and its link to the lockfile, and
independently parses VMTs of all 37 game classes. It **does not re-read source
archives** without `--archives` and **does not re-read the demo** without
`--dream-directory`. The remaining commands reproduce comparisons on raw inputs.
`inspect_dream` can fetch pinned UPX, unpack only the archived demo, and verify
it without running the demo; tools and binaries stay in gitignored `.local`.
`collect.py fingerprint` intentionally regenerates the fingerprint for research;
`collect.py verify` only compares. For RPC, use your environment config and
pinned `ghidra-rpc` via `uv run --frozen`, e.g.:

```powershell
python tools/recovery.py run --claim YOUR_CLAIM -- python decomp/experiments/script-engine-20261025/collect.py rpc --config .local/recovery-config.json --label manager -- decompile cossacks.exe 0x534F30 --timeout 30
```

The research database lacked function `0051F8A8` despite VMT entry confirmation;
`read-bytes` and independent Capstone disassembly were used without modifying
Ghidra. That entry and helpers `0051F140`/`0051F148` are absent from the pinned
index and are presented as bounded analysis spans rather than accepted functions.
This artifact does not claim index completeness or ownership of the entire window.
After the October 27 pause, two more RPC queries returned `Available: []` (no
loaded binary in session); archived as an environment error and excluded from
conclusions. Offline verification reads the pinned EXE and does not depend on
Ghidra state. Automatic re-analysis was not triggered.

## Scope Boundary and Next Steps

Added **0 bytes of recovered source**. The accepted ledger, fixed index,
`recovered/project.json`, and game EXE were unchanged. The game was not launched:
native code generation and preparation were verified statically, not runtime
execution of a compiled script. Third-party archives stay in gitignored `.local`.

Future searches should focus on `dsPasTokenizer` + `x64_Linker`, specific
mnemonics, and diagnostics rather than the DWS label alone. Further Dream
Scripter verification requires other historical versions or accessible sources,
as the single 2000 demo did not directly match. If a candidate archive surfaces,
`compare_candidates.py` provides a reproducible first filter, after which
non-trivial full bodies, types/ABI, and linked constants are needed. If lineage
remains unknown, independent recovery should start with bounded
tokenizer/diagnostics and `TDSManager` contracts rather than replacing the core
with modern DWScript. Any new source recovery requires a separate VA claim.

Primary sources: [DWS II](https://sourceforge.net/projects/dws/files/DWSII%20-%20Stable/V%202.0/),
[DScript mirror](https://github.com/adem0x/dscript),
[original Google Code metadata](https://storage.googleapis.com/google-code-archive/v2/code.google.com/dscript/project.json),
[RemObjects source](https://github.com/remobjects/pascalscript),
[Dream Company, 2001 archive](https://web.archive.org/web/20010410024220id_/http://dream-com.com/scripter.html),
[official demo, 2000 archive](https://web.archive.org/web/20000919052058id_/http://www.dream-com.com/Download/demos/scrdemo.zip),
[paxScript author announcement](https://groups.google.com/g/borland.public.delphi.thirdpartytools.general/c/97lwBgZjPjE).
