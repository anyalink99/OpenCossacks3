# Source revision: XDScriptSteamAPP callback adapters in one unit

This round installs 143 accepted Steam callback adapters again, at their identical intervals, from a better
natural source. It uses source revision v1 (tools/recovery_source_revision.py, owner decision 2026-11-30).
The earlier sources and proofs stay as frozen history, and no credit is added.

| Revised from | Rows | Bytes |
| --- | ---: | ---: |
| game-template-bodies-SteamEvents-20261124 | 125 of 126 | 22,787 |
| game-template-bodies-SteamEventRecords-20261124 | 17 of 18 | 4,030 |
| game-template-bodies-167-20261123 (slot 80) | 1 of 7 | 491 |
| **total** | **143** | **27,308** |

Slot 144 (0x703770, SteamEvents) and slot 143 (0x703654, SteamEventRecords) stay in their layers: a revised
layer must keep at least one row. The new unit still compiles them.

## Source

[pascal-game-template-bodies-SteamAPP-20261130](../../recovered/pascal-game-template-bodies-SteamAPP-20261130/README.md)
declares the real `TSteamCallbacksManager` in XDScriptSteamAPP, as the native class TypeInfo records it (VMT
0x6F4224, unit XDScriptSteamAPP, the only class of that unit). The adapters follow in slot order. The
adapter bodies are the accepted ones; only the borrowed `BorrowedPrefix` record views were replaced by the
class and its field types.

Result: a fresh compile numbers the adapters' anonymous `array of Pointer` types `.3` to `.147`, exactly as
the native image does (slot s gets `.(s+3)`). The earlier sources numbered them from `.2`, with a gap after
every adapter of another layer. Compiler measurement: a class declaration takes one anonymous-type ordinal,
and so does entering the implementation section. Records, static arrays, sets, method pointers and open
array parameters take none. The unowned native records are owned by the data family
anonymous-dynarray-typeinfo-20261130, which this revision enables.

## Proof

`build.py` is SteamEvents' builder (identical to SteamEventRecords') with round 167's
d7-large-body-bounds-v1 fallback for slot 80. It applies the same strict checks to every row:
* fresh Pascal/MAP compile;
* bounds and CFG;
* RTTI-anchored callback-table binding;
* the dynamic-array TypeInfo check: both self pointers, kind, element size, element types, varType and unit;
* exact link replay.

`verify.py` is SteamEvents' verifier plus round 290's source-revision handling.
Source edits and runtime behavior are pending.
