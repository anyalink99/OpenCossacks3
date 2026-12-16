# Refining Unknown Regions and Boundaries

This continues the v2 working index rather than declaring it complete. Investigation
by two Terra instances was bounded by a usage reserve: at 6% remaining, new exploration
stopped to leave at least 5% after integration and publication.

## Entries and Boundaries

The [entry pass](entries/README.md) examined all 2 953 addresses not processed
by the first audit. In 2 758 cases the existing strict native CFG analysis closed
the graph within a bounded search window; 195 did not close. The nearest known label
bounds the search but is not treated as a proven function boundary.

Direct references from the 2 997 258 bytes of the historical index were checked specifically for the new
addresses. After conflict checks, `sysutils.ReturnAddr` (4 bytes) was isolated
as one new proposal with a direct call, along with 17 conditional candidates.
For 2 935 records, deferred reasons were saved. These are not new accepted owners.

Combined with the previous audit, all 4 943 known candidate addresses received
bounded analysis: **28 proposals, 1 139 conditional, 3 776 deferred**.
Completeness of the entry list is not established. Indirect entries, references from
still-unrecognized code, shared tails, and call return contracts remain open.
Of the 17 new conditional bodies, ten have only direct calls and seven have indirect calls;
in the previous batch the corresponding counts were 701 and 421. Callee presence in the ledger
was not by itself used as proof of return.

## Unknown Bytes

The [region breakdown](regions/README.md) preserves an exact partition of the previous
1 391 542 unrecognized bytes. It found 1 114 bounded NUL-terminated gl/wgl names
totaling **22 759 bytes**. For each, instruction boundaries, address load into EAX,
and call to the common handler from indexed code were verified.
Three more bytes are the start of a function whose address is confirmed by a native VMT slot.
For the names, pointer passing and the `opengl32!wglGetProcAddress` import were also verified:
22 762 bytes are marked as observed data/code rather than merely a structural hypothesis.
Detailed evidence, confidence, and remaining caveats are in the report.

**1 368 780 bytes remain unrecognized**, including 135 680 bytes of the `.bind` tail:
a section name does not prove packing, encryption, or content purpose.
Relocation sites and neighboring functions were not used to invent data or code
boundaries. Padding between names was likewise not automatically accepted as owning data.

## Usage

```powershell
python tools/recovery.py catalog --status proposed_direct_entry_cfg_owner
python tools/recovery.py catalog --status conditional_direct_entry_cfg_candidate
python tools/recovery.py catalog --regions --limit 10
python tools/recovery.py catalog --regions --va 0x4B455C
```

The active catalog contains the new statuses and candidate extents; `--regions` reads
the attached unknown-regions report with pinned-input verification.
Proven `ranges` were not expanded with proposals. The VA count remains 27 382,
completeness and independent build are not reached, and source coverage stays 18.6714%.

The `analyze.py` scripts in the two subdirectories reproduce only their new
analyses; the full game and old proofs are not run. The working-index generator
updates the catalog from the reports. Unchanged source/index/ledger/build inputs
are preserved, and source credit is zero. On the merged batch, input consistency
and region/candidate lookup are verified; historical compilations and the full EXE
are not repeated.

For a complete semantic index, it remains necessary to establish the purpose and
ownership of remaining regions, resolve conflicts and boundaries, inspect
table/indirect entries, and demonstrate that no unexamined code regions remain.
Complete physical file coverage alone does not prove this.
