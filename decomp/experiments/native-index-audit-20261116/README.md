# Complete EXE Inventory — November 16, 2026

**The entire file is accounted for: 5 768 048 bytes, with no gaps or double counting.** Primary metric:
**1 076 974 / 5 768 048 = 18.671377215%** of bytes from installed accepted Pascal
and source data definitions. This is source coverage, not game readiness.
The purpose of all regions is not yet established; the current build depends on the original binary.

Audit performed after source-checkpoint `b61c80faf730cb66ab979465e9a32f7aeb0764af`.
Reference binary: SHA-256 `1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
No new Pascal bodies were added; previous proofs, native index, and ledger were not modified.

## File Contents and Byte Provenance

| Build origin in main `tools/recovery_data.py` path | Bytes |
| --- | ---: |
| Installed accepted Pascal: 10 242 bodies | 1 076 970 |
| Source data definition: `EPSILON2` | 4 |
| Native instructions translated to ASM | 1 923 561 |
| Instructions retained verbatim as fallback | 10 852 |
| Stock DCU: 94 entries, no source credit | 4 115 |
| Retained fragments of original image | 2 752 546 |
| **Total** | **5 768 048** |

This is a non-overlapping breakdown **after** installed Pascal replacements. Old
manifest counters before replacements cannot be added to Pascal. The last retained row
includes both known resources/metadata and unrecognized regions: "retained from
original" does not mean "unknown purpose". ASM and DCU receive no Pascal credit.
The legacy mixed command retains four DATA bytes from the original, so its
source total is 1 076 970 bytes. Proving whole-module independence is a
separate task: having a source body does not eliminate its native calls and data.

| Physical layout, including padding | File bytes |
| --- | ---: |
| PE headers | 1 024 |
| CODE | 5 180 928 |
| DATA | 45 056 |
| .idata | 16 896 |
| .edata | 512 |
| .rdata | 512 |
| .reloc | 248 320 |
| .rsrc | 128 000 |
| .bind | 146 800 |
| **Total** | **5 768 048** |

BSS (36 977) and TLS (44) occupy **37 021 bytes in memory only** and are listed
separately. This file has no unaccounted overlay between or after sections.
A section with the execute flag may contain data; a section name does not prove function.

[Physical map](physical/README.md) contains 75 715 intervals with file offsets,
VA, section, build method, source availability, owner ID, and a separate
subsystem hypothesis. [owners.json](physical/report/owners.json) links
installed and experimental bodies to proof sources. Lack of identification is
explicitly visible in the map; it does not remove bytes from the denominator.

## Where the Index Is Incomplete

[Entry registry](entries/README.md) preserves **74 559 observations / 25 769 distinct
addresses**: IDR, metadata entrypoints, and 20 793 VMT slots. All VMT slot values and
self-pointers were verified against the actual reference bytes. In executable sections,
**4 943 distinct off-index candidate addresses** not yet covered by an
accepted interval were found. These are not 4 943 proven functions: aliases, data,
internal entries, and label errors are possible. The original IDR entrypoint/offset
mismatch is preserved in the report rather than silently fixed.

Already accepted **18 240 off-index bytes** are fully broken down by owner:
11 485 bytes across 567 indexed roots and 6 755 bytes across 71 roots missing
from the index. This is already recovered code; there is no double credit.

[Boundary audit](boundaries/README.md) covers 1 990 roots: all eligible
off-index VMT entries and 96 previously identified network addresses.

| Outcome | Addresses | Candidate bytes | Meaning |
| --- | ---: | ---: | --- |
| VMT + IDR + terminal CFG owner proposal | 27 | 1 221 | No calls, external jumps, or detected conflicts; entries from off-index code are not yet exhaustively surveyed |
| Conditional VMT/CFG candidate | 1 122 | 158 994 | Boundary depends on return behavior of direct/indirect calls; ownership is not yet established |
| Deferred | 841 | Not counted | Individual reason in report: unclosed CFG, unsupported jump, missing independent label, and other limits |

27 and 1 122 are **proposals**, not a new index and not Pascal credit. No
"until next IDR label" boundary is used. Overlaps were checked against known owners, accepted
intervals, and other candidate extents, known internal entries, and direct entries from all
2 997 258 bytes of the old index. This is not an analysis of all possible indirect entries.
[index-extension-proposal.json](boundaries/index-extension-proposal.json)
stores already-accepted gaps and new proposals separately.

## Available Sources and Missing Pieces

[Source catalog](sources/README.md) links **245 installed layers**,
their units, guides, and proofs. The ledger holds 10 322 bodies / 1 081 796 full bytes;
**80 bodies / 4 826 bytes** exist only in accepted experimental proofs,
are not installed, and do not overlap installed bodies. They are excluded from the current
numerator. Integration will require verifying the installation path rather than new decompilation.

3 347 tracked source and support files are available under the paths and extensions
listed in inventory.py, representing 2 838 unique content SHAs. These include
793 Delphi Source files (695 Pascal) and license.txt; file presence does not prove
a match with the game. Duplicates, support binaries, and frozen snapshots are listed
under separate roles. [readiness](sources/readiness.json) preserves 25 documented
module status rows; remaining stages stay unknown where no evidence exists.

The baseline semantic breakdown leaves **1 391 542 executable section bytes
unrecognized**. Another 704 368 bytes have only a heuristic Delphi-string indicator;
subsystem attribution by neighboring names is likewise unproven. The native CFG audit
adds local evidence on top of the map, but does not recolor proposals into
accepted owners. Completeness of functions, RTTI/tables, globals/init, indirect links,
and runtime closure is not yet established. Listing imports/resources in PE inventory
is not proof of reproducing them from source definitions.

## Next Practical Scope

1. Formalize native ownership extension for the already-proven 18 240 bytes while preserving
   historical entry versions; review the 27 strongest new proposals.
2. For the 1 122 conditional candidates, establish nonreturn/tail/SEH contracts of callees
   and unknown entries; triage remaining addresses by specific reason.
   An off-index address alone is no longer a reason to discard a family.
3. Check installation of the 80 already-accepted experimental bodies and select next
   batches by API connectivity and availability of matching Delphi/other sources.
4. Alongside future code, recover data, VMT/RTTI, globals/init, and
   resources. Remove dependencies on the original; confirm source-edit/runtime
   only for actually completed scope, never by coverage percentage.

The old index percentage is no longer the current metric. The frozen index itself
is preserved for proof reproducibility; it must not be extended automatically from labels
or executable section size. This stage ends with audit and publication,
without resuming bulk recovery.

## Reproduction and Verification Scope

Each subdirectory contains a script and input SHA-256 hashes. Commands run via
`tools/recovery.py run --claim CLAIM -- ...`; boundaries are analyzed with the existing
strict native CFG helper. The top-level `verify.py` verifies consistency of published
reports, complete physical coverage, input hashes, and build-input invariance
relative to `b61c80f`. This is a narrow audit check, not a source recompilation.

The full source-checkpoint EXE was previously built and matched the reference byte-for-byte.
For unchanged executable inputs, compilations, historical suites, full EXE builds,
game runs, and source-edit tests were not re-run here. The four DATA bytes
rely on the saved proof [source-data-79](../source-data-79/proof.json)
and unchanged Pascal rather than a freshly declared run.
