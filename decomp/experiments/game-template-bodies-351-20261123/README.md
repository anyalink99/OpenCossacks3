# Template round 351: wave12 ordinary__e48 (delphi70)

Routine proved by a wave 12 worker (2026-12-03): natural hand-written Pascal for game code; callees and globals are
dep_<VA>, classes are views with the native field offsets.

00723E48 `TX.sub_00723E48` (XMapGenerator, `TXMapGenerator`, 2355 B: the index row 0x723E48..0x72476D and the finally
handler of the string temp of `dep_008CE498('Adding patterns')` past it, profile d7-except-combo-v1 as in rounds
269/283/310). The "Adding patterns" pass: for every climatic zone K it sums the pattern weights over the local map cells
of the zone's mode (four loop nests), clamps the two sums and stores the rounded counts; then it fills the pattern cover
list in two passes. Drafts: wave 11 CODEX3 (E48N), wave 12 CODEX4 (decision a), CODEX5 (decision b).

Decision a (register of the map element at the four Find sites): a local item variable,
`G := F8C[I][J]; T := C.F5C.dep_00730294(G.FC);` (CODEX4). G lives in eax from its assignment to the `.FC` load, so the
element pair frees only edx and the receiver C.F5C goes to eax, as in the native body. G takes the frame slot of one
of the draft's unused locals.

Decision b (the outer FOR headers of loop nests 2 and 3, `for I := F4.FCellsResolution to F4.FCellsResolution * 2 - 1`,
load `Self.F4.FCellsResolution` twice, while the inner headers share it). Mechanism, measured in DCC32 7.0 and 7.1:
- value numbering does create the start/bound CSE temp in every header (FOR handler 0x439870 numbers the count
  statement, which holds both trees, in the outer context);
- the register allocator (0x433E44) sorts the variables and CSE temps by weight (stable insertion sort) and keeps only
  the top 31 candidates. A CSE temp that falls out of the top 31 is undone, and the expression is computed again.
  The accepted round 118 body GB0071EF40 shows the same thing: its outer `wt.F1C` temp (weight 512) ranks 32nd and is
  not shared, while its inner one is.
- weights: the routine body sits in the top `if` (129). The K loop multiplies by 4. Each then-only `if` body gives
  W/2+1, and else-if branches halve again.

The source therefore has two natural properties:
1. The zone test of the K loop is written as nested then-only ifs:
   `if C.FC <> nil then if (<mode tests>) and (not C.F3D or C.F3C or (Z <> 0)) then begin ... end`. The short-circuit
   code is identical to one `and` chain, but the nesting halves the block weight. The two outer CSE temps (68) become
   the lightest candidates.
2. The two final loops are written `with F48.dep_007313E8.F18 do for I := 0 to FC - 1 do ...`. Their two with-temps
   replace a local list variable and add the 31st candidate, so both outer temps fall out of the top 31. Two splits of
   the nested condition (`(C.FC <> nil) and <mode tests>` / `<F3D test>`, and three single ifs) also give 0
   differences.
The with-temps take the frame slot of the list local and of one unused local (A3), so the frame stays 0x78. Unused
locals D3..D13 remain (A3). TL54 keeps its virtual methods as slots V0..V18 (V2, owner decision 2026-12-03 04:28).

Alternatives measured (all with decision a's local G; differences are instruction lines over the 792 instructions):
- one `and` chain in the K loop, local L in the final loops (the draft): 492 differences (masked frame). Both outer
  headers share the CSE; only a redundant `TX(Self)` or `(Self as TX)` cast on the bound gives 0 differences, and the
  owner did not approve it (2026-12-03);
- nested ifs alone: loop 3 native, loop 2 still CSE (its temp is the 31st and last kept candidate);
- `with` statements alone: 492 differences;
- `with F4 do` around the loop-2/3 FORs plus nested ifs: native headers, but the loop-3 with-temp falls out of the top
  31 and lives in memory;
- removing D10/D11/D12/D13 instead of a D2..DB local: 27/53/58 differences (frame slot order);
- bound and start spellings: a local copy `N := F4.F1C`, properties, inherited fields, `with Self`, `absolute`,
  11 arithmetic spellings of the bound; all keep the CSE or move a variable to memory (wave 12 CODEX4 blockers-v2,
  CODEX5 status).
Delphi 7.1 compiles the same code; the round uses 7.0 like its draft round.

`build.py` is round 246's. Every body is compiled fresh and proved by the strict checkers and exact replay. Source
edits and runtime behavior are pending.
