# Dependency Graph and ABI Observations for Cossacks 3

Across 49 archived VCL142 rejections, searching for an independent witness via the graph closed **0 of 80** open address pairs. Six pairs had references from previously accepted functions, yet for none of them did the historical VCL142 layer provide a compatible operand confirmation. Exhaustive scan of all eligible accepted witnesses at the same revision likewise yielded zero. In a separate positive control, the graph located both known bindings. [Per-body and per-pair results](backtest.json).

## Graph

The local SQLite database lives at `.local/native-abi/graph.sqlite` in the root of this clone. The [receipt](graph-summary.json) records input hashes, indexer hashes, library versions, and per-process work totals. Pinned EXE SHA-256: `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`. Repository snapshot: `8339ed83635d4dad0977adb656d9dc2c9858eb65`.

| Recorded item | Count |
|---|---:|
| Addresses from working index and local ledger | 27 429 |
| Addresses with ranges from ledger / remaining owner index | 14 163 / 10 038 |
| Candidates, including rangeless | 3 228 (681 rangeless) |
| Addresses with only part of specified range decoded | 11 |
| Direct calls / indirect calls | 126 052 / 17 923 |
| All operand rows (incl. branches, address expressions, memory accesses) | 680 924 |
| ABI observations | 62 388 across 25 911 addresses |
| Delphi classes / virtual slots / named metadata fields | 1 308 / 20 793 / 319 |

Two processes handled 13,669 and 13,760 entries; decoding, writing rows, and creating SQL indexes took 9.02 s (excluding startup and final SQLite integrity check, which passed). Saved SQLite SHA-256: `c3e493ff9338b3f179a218bcdc043aeeb5e6a8572a6282e448d4065dae3cb210`.

Function IDs are numeric VAs. Each operand row records range owner, exact instruction VA, operation kind, known target or register/base/index/displacement, width, and Capstone access flags. Indirect call slot addresses identify the slot; virtual call receivers must be established separately. Every VMT entry is checked against the pointer in the EXE itself, and the class table stores parent VMT and instance size; interpreting offsets on a concrete object requires type confirmation.

ABI is represented by observed integer `EAX`/`EDX`/`ECX` reads along the initial straight-line block before first write plus immediate `RET` operand (zero for plain `RET`). Capstone read modeling may include register-zeroing idioms; Pascal types, parameter counts, and return types require separate evidence. Ranges are scanned linearly: `function.extent_kind` indicates boundary basis, while `decoded` and `span_bytes` expose incomplete decoding. Candidate rows may include speculative or re-interpreted instructions. Call counts tally rows by owner; unknown unbounded regions remain open.

## Queries

From the clone root in PowerShell using the recovery Python environment:

```powershell
$e = 'decomp/experiments/native-dependency-abi-20261121'
python "$e/query.py" function 0x47a0fc
python "$e/query.py" references 0x8fbe74
python "$e/query.py" class TScreen
```

The first query returns ranges, names, ABI, virtual slots, and outgoing operands; the second finds, among others, the global-slot access from `TScreen.Destroy`; the third returns the class VMT and slots.

## Historical Rejection Backtest

Before reading stored verdicts, forecast `658b7dead90211507dc9657b8f63c478248512c752ef08a1626ab4bfd87e6a60` and witness cutoff `837b45adb6b5f42a3c74ab9be7df5e64d8ba4eff` were frozen. Search followed incoming references, allowing only functions already accepted by that cutoff as donors and excluding all 49 tested functions. The database uses current boundaries on the same unchanged EXE. Crediting required separate historical donor boundaries, original MAP and DLL, matching native bytes, exact instruction location, and replay of the donor's accepted proof. The retrospective test used saved hash-checked build artifacts and operand-level strict replay without invoking the compiler.

Initial bindings alone produced 49 rejections; standard historical prep closed 4 bodies (315 bytes). Both runs matched every archived rejection or full passing proof hash. Graph lookup added 0 bodies in either variant; none of the 80 open targets in this sample was a recorded virtual-slot target. This measured searching for compatible accepted witnesses; independently recovering types and ownership of global slots requires additional rules.

The positive control uses separate revision `a8a21f9d`: two callback variables were confirmed at distinct instructions of `TScreen.Destroy` via replay, and shifting the native address by 4 bytes on either pair rejected the witness. These two results are kept separate from the historical sample.

## Reproduction

In a separate clone with a configured environment and maintenance claim, run via `tools/recovery.py run --claim CLAIM --`, specifying a fresh output DB path and the saved carrier with pinned receipt `853241ed969c3040c5854b113708e3845cd7fd8947a9445a19860055cf9d5458`:

```powershell
python tools/recovery.py run --claim $claim -- python "$e/build_graph.py" --workers 2 --out .local/repeat/graph.sqlite
python tools/recovery.py run --claim $claim -- python "$e/backtest.py" --graph .local/repeat/graph.sqlite --carrier $carrier --out .local/repeat/backtest.json
```

This work is diagnostic only; the installed manifest, ledger, and source-coverage numerator were not modified.
