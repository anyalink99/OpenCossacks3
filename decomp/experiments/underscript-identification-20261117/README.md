# User-supplied underscript candidate — 17 November 2026

At the user's request, paxCompiler research was paused and its shared resource
claim released. Its partial results and 17 vendor ZIPs remain locally preserved.
This separate investigation uses resource claim
`1ecb1ccb-1786-4e1c-a4bd-f274d1da9316`, actor `codex`.

Inspected [ForwardDelphi/underscript](https://github.com/ForwardDelphi/underscript),
commit `4027d1750f105d1345fbee0323c504b3c92c3eb2`, dated 2020-11-23.
The repository is a Lua extension that embeds multiple language engines. Its
Pascal integrations contain both DelphiWebScript II and RemObjects Pascal Script.

**No direct match to the game's ds/TDS compiler was established. New accepted
source bytes: 0.** This does not exclude a renamed or substantially modified
ancestor, and does not establish a different vendor for the game.

## Findings

| Inspected scope | Pascal/include files | Native script class names | Native script unit names | Rare markers |
| --- | ---: | ---: | ---: | ---: |
| Entire current repository | 147 | 0 | 0 | 0 |
| `src/thirdparty/pascal` | 39 | 0 | 0 | 0 |
| `src/thirdparty/pascal_rem` | 43 | 0 | 0 | 0 |

The marker scan also covered all **39 reachable commits / 352 unique historical
Pascal/include blobs**. None contained the eight selected native markers,
including `TDSPasToken`, `TDSTypeArray`, `TDSCompiler`, `TDSManager`,
`TX64_Linker` and `x64 Compiler`.

The bundled DWS component's `GetVersion` returns **`2.0.beta.1`**.
Its API is `TDelphiWebScriptII`, `Tdws2Compiler`, `TProgram` and `IDebugger`;
the wrapper calls `dws1.Compile(script)` and then `FPrg.Execute`.
These are real DWScript sources, but they do not identify the game's
`TDSCompiler`, `TDSProgram`, `IDSDebugger` or `x64_` backend.

## Comparison with the previously inspected source archive

Compared all 39 bundled DWS Pascal/include files to the `Source` directory of
the pinned `dws2src20-20030907.zip` archive:

- **37/39 are identical after newline normalization.** Raw hashes differ due
  to newline representation; no raw equality is claimed.
- `dws2Symbols.pas`: changes `IFDEF WIN32` to `IFDEF MSWINDOWS`.
- `dws2Tokenizer.pas`: adds `Catarinka.inc` and conditional Delphi XE2+
  qualification of `FormatSettings.DecimalSeparator`, plus blank lines.

Complete differences and hashes are in [report.json](report.json). These two
portability changes do not supply a new native generator or the missing TDS
object model. The previous DWS II compiler-probe evidence remains a separate
historical result; **this fork was not freshly compiled or machine-code-proved**.
No claim is made that its external Catarinka dependency has been checked.

## Reproduce

The full bare repository and pinned ZIP are under ignored
`.local/underscript-identification-20261117/`. The source archive's SHA-256,
commit, source-file hashes, previous-archive hash and scanner inputs are recorded
in the report. No game, demo or downloaded library was executed.

```powershell
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/underscript-identification-20261117/inspect.py
```

The command compares sources and history; it does not install Pascal layers or
change the accepted ledger, frozen proofs, existing checkers or game EXE.
No full-EXE or runtime validation is needed for this research-only result.
