# FG Sixth Publication — November 26, 2026

Third batch of static `AnsiString` objects from installed Pascal expressions (704 objects, 14,538 bytes) and template
rounds 96–111 excluding 102 (259 game-code procedures, 216,635 Pascal bytes) on top of `07a0a52b`. Agent waves 22–25:
off-index procedures, final remaining indexed procedures, procedures with `try`/`except` (rounds 98, 99, 103, 108), and
giant 2–25 KB procedures emitted by generators from the native instruction stream.

New strict profiles in `decomp/toolchain/c3`:
- `d7_typeinfo_objects` (`d7-typeinfo-objects-v1`, from round 96) — structural identity of `TypeInfo` cells for
  dynamic arrays, records, static arrays, and ordinal types;
- `d7_large_bounds` (`d7-large-body-bounds-v1`, from round 100) — frozen `regex-62` traversal over SHA-pinned source,
  raising only resource limits (65,536 bytes, 32,768 instructions) and allowing the trailing `movsb` of an inline
  record copy;
- `d7_case_record_copy` (`d7-guarded-dense-case-record-copy-v1`, discovery prover only; round 102 using it was withdrawn
  because the image installer does not recognize this profile) — accepted `d7_case_link` over SHA-pinned source allowing
  `movsd`/`rep movsd`/`movsb` copies.

Data layer: `installed-ansi-literals-3-20261126` (overlay on fragment strings, own `verify.py`). Reviewed historical
inputs: discovery prover `tools/d7_lifter/probe.py` (reverted to new profiles), `tools/d7_lifter/pack.py` (refusal on
strings longer than 1,023 chars), `tools/d7_lifter/finalize.sh` (post-verify input audit), and
`native-index-audit-20261116/physical/inventory.py` (string batch 3 adapter).

Correction: round 106's README and commit message report 5 procedures / 12,137 bytes; 4 procedures / 9,730 bytes were
installed (the fifth, `0077275C`, is in round 108). This is also noted in round 107's README.

```powershell
python decomp/experiments/run-20261126-publication-6/runner.py validate --claim UUID --cache CACHE
python tools/recovery.py publish --claim UUID
```

The route replays proofs for all new rounds and the string layer, checks the catalog, builds the full EXE via the
canonical cache and compares it against the reference binary, and checks the ledger and coverage map. Established:
4,435,099 / 5,768,048 bytes. Source edits and in-game behavior verification remain pending.
