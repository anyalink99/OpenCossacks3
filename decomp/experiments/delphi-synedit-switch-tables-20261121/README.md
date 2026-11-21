# Delphi 7 SynEdit dispatch tables

Two existing editable carriers compile five MAP-owned bodies. Their fixed slots
cover 14,414 unique source bytes, including 9,873 outside the historical index.

| Symbol | Native VA | Bytes |
| --- | --- | ---: |
| `SynEdit.TCustomSynEdit.ExecuteCommand` | `0x8B59C8` | 9,396 |
| `SynEdit.TCustomSynEdit.UndoItem` | `0x8B4248` | 1,812 |
| `SynEdit.TCustomSynEdit.RedoItem` | `0x8B39C0` | 1,525 |
| `SynEdit.TCustomSynEdit.DoCaseChange` | `0x8B9CA4` | 900 |
| `SynHighlighterPas.TSynPasSyn.MakeMethodTables` | `0x8BEEF8` | 781 |

The verifier proves the complete CFG including guarded jump and selector tables,
nested finally frames, MAP source ownership, independently paired code/data
addresses, relocations, and exact replay. The local claims snapshot, unchanged
ledger base, and packed manifest establish the installation scope. Separate
coverage records exclude retained dependency bodies.

Run `verify.py` with the pinned recovery Python for a fresh Pascal/MAP replay.
Run `check_installation.py decomp/game/cossacks.exe` from the repository root
with the same interpreter for the production fixed-slot apply test. That test
compiles both probes and replaces only these five slots in memory.

A change to one of these bodies requires fresh proofs before fixed-slot replay.
The source-edit and runtime stages remain pending.
