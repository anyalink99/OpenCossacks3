# Label and Metadata Entry Audit — November 16, 2026

The registry `entries.json` and `entries.csv` preserves individual observation records: all **25 561** IDR address lines, all **28 205** `delphi_metadata.entrypoints` facts, and all **20 793** virtual method slots. Total: **74 559 records**, **25 769 distinct addresses**. Counters and input hashes are in `summary.json`. `metadata_links` facts were verified as a multiset against the raw metadata-entrypoint facts; the `metadata_link_index` field references the corresponding record in the raw links file. Duplicate labels, differing names, inherited slots, and matching metadata facts are not collapsed.

Address classification and record / distinct address counts:

| Class | Records | Addresses |
| --- | ---: | ---: |
| Exact frozen index start | 53 956 | 20 727 |
| Inside indexed chunk, possible alias | 10 | 6 |
| In gap between chunks of one owner | 4 | 4 |
| In accepted interval outside index | 102 | 56 |
| Unindexed candidate in executable section | 16 686 | 4 943 |
| Non-executable section or unmapped | 3 375 | 31 |
| Invalid address or label name | 426 | 2 |

These classes follow the listed priority, while `index_owners`, `index_gap_owners`, `accepted_owners`, and `active_claims` record overlaps independently of class. Gap means only a position between extreme chunks of the same owner, not a proven body or ownership of the gap. Inclusion in an executable section does not establish a function start, boundary, reachability, or data purpose. Record and address counts must not be treated as function counts, EXE share, or source credit. Size is never inferred from the next label. Index and ledger were not modified.

For every VMT slot, the original four bytes in the pinned PE and the self-pointer in the Delphi VMT header were verified: **20 793 / 20 793** slots and headers matched. This confirms a specific table reference, not a full function boundary. `slot_va`, `slot_bytes_verified`, and `vmt_self_pointer_verified` are available in both tables. Metadata may contain other kinds of references; they are not declared VMT. No additional independent calls or exports are asserted here.

IDR has one mismatch between the offset field and address suffix: `EntryPoint_0096C310`, offset `00503310`. Address 0096C310 matches the PE entrypoint; both values and `offset_consistent=false` are preserved without silently fixing the source line. The `active-claims.json` snapshot contains **151 active claims** at capture time, pinned to remote main `b61c80f`; it is not a live lock. 96 addresses from the preliminary network survey were found in IDR and classified as executable unindexed; 39 of them have 64 verified VMT slots in the snapshot. Matching a start address against a claim does not replace full-body overlap checking.

Reproduction from repo root (requires pinned `decomp/game/cossacks.exe`):

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/native-index-audit-20261116/entries/audit.py
```

The script verifies the EXE hash, index hash, and metadata identifiers, full multiplicity of lines and metadata facts, and checks examples of chunk start/interior/boundary plus a known accepted camera entry outside the index. It saves the full JSON/CSV and summary, modifies no old data, and runs no compilation. The historical accepted ledger and active claims set in the report are point-in-time snapshots; when inputs change, counters must be recomputed and a new snapshot documented.
