# Loops, try shapes, multi-chunk and out-of-index routines, round 36

347 game routines (27,714 bytes), found by two discovery passes of the extended lifters on
2026-11-23 over three pools: unaccepted single-chunk routines of the frozen index, multi-chunk
index entries (`pool.py --multi`), and VMT-slot candidates outside the fixed index from the working
index (`native_index_v2.json`, `conditional_vmt_cfg_candidate` / `proposed_vmt_cfg_owner`). The
lifters are `tools/d7_lifter`; their copies here are the frozen generator inputs. New since
[round 35](../game-template-bodies-35-20261123/README.md):
- `for I := X - 1 downto 0` loops; methods whose Self is unused keep Self loaded by the caller;
  pushes count as stack arguments only when the callee pops them (`ret N`).
- `try` shapes: AnsiString field addresses by `add eax, N`, by-value AnsiString stack parameters,
  `TObject.Free`, Word immediates. Routines with `try ... except ... end` proved in the same
  passes are credited in their own layer as [round 38](../game-template-bodies-38-20261123/README.md):
  the production builder replays exception receipts only from a dedicated layer.
- Multi-chunk routines: an index entry whose chunks are separated by exception handlers the index
  left out is taken from its first to its last chunk.
- Out-of-index routines entered from a validated VMT slot with a closed CFG.

`build.py` is round 35's plus two rules (the second is used by round 38):
- `handler_gaps`: a row may span several chunks of its index entry only when every gap decodes to
  exactly `jmp @HandleFinally; jmp <inside the row>` and belongs to no other index entry.
- `try`/`except` rows (selection `profile`) are proved and replayed by the accepted
  `d7_except_link` profile (`d7-except-complete-multiframe-v1`); its receipt is the row's link
  proof, which the production builder replays through `d7_except_install`. Their span must
  overlap no other index entry.

Each row reports its indexed bytes and its bytes outside the index separately. The shared claim
covers index entries by VA and every other byte (gaps, tails, out-of-index routines) as explicit
ranges with an ownership note. Every body is compiled fresh and proved by the strict checkers and
exact replay.

    python decomp/experiments/game-template-bodies-36-20261123/verify.py

Source edits and runtime behavior are pending.
