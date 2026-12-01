# Integrating anonymous-dynarray-typeinfo-2-20261130 (240 B)

## Wave 8 rebase (DATAR, 2026-12-01): current base

Re-proved on the scratch ROOT `C:/Temp/datar/s` (manifest and `recovery/` of HEAD f0dc7da75 = origin/main bd75a9cf9
+ coverage map, rounds 327-329, alignment fill batch 21 and compiled literal pools), after the DATA7 families and initialized-globals-3 (`.local/wave8/DATAR/tools/
chain_anon.sh`, logs `.local/wave8/DATAR/evidence/`). ANON's SteamAPP revision and anonymous-dynarray-typeinfo v1 are
committed on this base, so their steps below are done. Run `mkdir .local` in a fresh clone first (build.py writes its
archive under `.local/game-template-bodies-<unit>`).

Result: **240 B** (6 records, 234 B + 6 B tail, 50 fields, units XTerrainDataLite and OSWZipFile), identical to the
wave-7 proof; `discover --check` and the installed view pass, `project_manifest.py check` passes, the 4 negative
tests are refused (`anon2-*.log`, `anon2-tests.txt`). excluded-reservations.json is `[]` (no active claims on
2026-12-01); inputs-sha256.json re-pinned with `.local/wave8/DATAR/tools/mkpins.py` (14 pins).
The guarded inventory after v2 could not run on the scratch because the two revisions are not recorded in the
revision history (needs commits); the +240 B are therefore proved by the family's own verify only. The integrator's
inventory after step 8 of the revision INTEGRATION.md files is the first guarded count. Note: v1's standalone
`verify.py` already fails on the unmodified repository base ("Incomplete property overlay" from
editor-type-declarations' peel, because newer families are installed on top); this is not caused by v2.


Proposal by ANON2 (wave 7), 2026-11-30. No repository, Git or coordination change and no claim was made.
Proved on the scratch ROOT `C:/Temp/anon2/s` (logs in `.local/wave7/ANON2/evidence/`).

**Order:** (1) game-template-bodies-SteamAPP-20261130 and (2) anonymous-dynarray-typeinfo-20261130 (ANON's
INTEGRATION.md files), (3) game-template-bodies-XTerrainDataLite-20261130 and
game-template-bodies-OSWZipFile-20261130 (their INTEGRATION.md files), (4) this family. v2 composes over
v1 by peeling, as v1 composes over class-typeinfo-counts.

## Steps

1. Copy the directory; all files are LF. Do not copy proof.json (the install writes it).
2. Build a fresh guarded inventory on the base that carries step 3:
   `python decomp/experiments/source-revision-views-20261130/inventory.py --output INV`.
   Refresh `excluded-reservations.json` from `python tools/recovery.py status` (the sorted `[start, end)`
   target ranges of all active claims, without this family's own claim). The proposal holds ANON's 20:23
   snapshot; none of its ranges touches 0x59B5C0..0x59B66D or 0x4A06CC..0x4A0713.
3. `python decomp/experiments/anonymous-dynarray-typeinfo-2-20261130/discover.py INV --check`.
   * If it differs, rerun it without `--check` and review records.json, selection.json and
     recovery-targets.json (expected: 6 records, 240 B, units XTerrainDataLite and OSWZipFile).
   * A witness refusal means that the revision layer is not the round's compile or that a record differs: stop.
   * Then rewrite inputs-sha256.json with `.local/wave7/ANON2/tools/mkpins.py ROOT`: this family's `.py` and
     `.json` files except verify.py, proof.json, recovery-targets.json and inputs-sha256.json; the
     editor-type-declarations producer/physical/verify; the carrier compile; fixed_image.py; TypInfo.pas; NASM.
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Anonymous dynamic-array TypeInfo v2: element records, XTerrainDataLite, OSWZipFile (anonymous-dynarray-typeinfo-2-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/anonymous-dynarray-typeinfo-2-20261130/recovery-targets.json -- python decomp/experiments/anonymous-dynarray-typeinfo-2-20261130/verify.py --install
   python tools/project_manifest.py check
   ```

   On the scratch base the install wrote 50 fields in two chunk rewrites
   (`decomp/recovered/anonymous_dynarray_typeinfo_2_30/chunk_00491002.asm` and `chunk_00591011.asm`), the
   manifest rows and proof.json (about 2.5 minutes).
5. Register the adapter at the very top of `storage_adapters()` in
   `decomp/experiments/native-index-audit-20261116/physical/inventory.py`, above v1's block. Use the shape of
   v1's block (anonymous-dynarray-typeinfo-20261130/INTEGRATION.md, step 5) with the name
   `anonymous-dynarray-typeinfo-2-20261130`, the source prefix `anonymous_dynarray_typeinfo_2_30/chunk_` and the
   message "Different installed anonymous TypeInfo v2 chunks".
6. Fresh guarded inventory. Expected: +240 B, evidence
   `decomp/experiments/anonymous-dynarray-typeinfo-2-20261130/proof.json`.
7. Ledger: `--experiment .../proof.json --experiment-verifier .../proof.json=.../verify.py`; +240 B in the
   data/metadata row.
8. Rerun the alignment-fill generators (linker-alignment-fill-typed, data-alignment-zero-fill). The fill bytes
   0x59B615..0x59B617 (between XTerrainDataLite `.3` and `.4`) and 0x4A06EF (between OSWZipFile `.2` and `.3`)
   stay unowned in v2.
9. Documentation: SOURCE_DATA.md (eliminated: XTerrainDataLite `.2`..`.5` and OSWZipFile `.2`/`.3`, now from
   the real units' field declarations; remaining: see `.local/wave7/ANON2/README.md`), PROGRESS.md, RECOVERY_HISTORY.
