# Source and Readiness Inventory

The snapshot of executable inputs corresponds to `b61c80faf730cb66ab979465e9a32f7aeb0764af`, actor Niotid; PROGRESS was recomputed after replacing the primary metric. This is an accounting of existing evidence and available files, not a new proof or partition of the 5 768 048 EXE bytes. The [complete physical breakdown](../physical/README.md) is published separately; a source receives no credit merely from existing on disk.

- [layers.json](layers.json) / [CSV](layers.csv) — all 245 installed layers, 10 336 function entries, their origin, proven intervals, source directories, and proof/guide links. Of these, 10 242 entries match the accepted ledger by VA and occupy 1 076 970 full proven bytes; 94 stock DCU entries are not recovered Pascal. Legacy layers without an origin are explicitly tagged `legacy_unspecified`, and their credit comes from the ledger rather than an assumed origin.
- The ledger holds 10 322 bodies / 1 081 796 full bytes. [80 entries / 4 826 bytes](accepted-not-in-layer-entries.json) appear in historical experiment proofs but have no matching installed function entry; verification confirmed they overlap no installed body. A separate installation-path check is required: do not automatically treat them as installed source code.
- [units.json](units.json) / [CSV](units.csv) — aggregation by unit name and origin, listing layers and proof sources. A unit name does not prove subsystem completeness.
- [source-files.json](source-files.json), [families](source-families.json), and [SHA deduplication](content-dedup.json) — 3 347 tracked source and support files across the paths/extensions configured in the script, representing 2 838 unique contents. Corresponding CSVs are included. Roles separate Delphi reference files, recovered carriers, and experiment snapshots; duplicate SHA does not yield extra source credit. Source directories `decomp/source` and `decomp/game` were also checked. Every carrier referenced by an installed layer is listed. Binary support files do not become sources.
- Delphi 7: 793 files in archived `Source`, including 695 `.pas`, plus `license.txt` at root: 794 manifest files total. This is an available reference snapshot, not 695 recovered units. The original ISO is not included; extraction constraints and provenance are in the [archive README](../../../reference/delphi7/README.md).
- [readiness.json](readiness.json) / [CSV](readiness.csv) preserves the 25 module table rows from PROGRESS with exact stage wording, caveats, and links. For remaining layers, API, source-edit, and runtime status stays `unknown` until a separate guide provides verifiable information. EXE match and compile proof alone do not confirm behavior, editability, window operation, or gameplay.
- [dependencies.json](dependencies.json) separates source-owned CODE, data, retained native/ASM/DCU/opaque, metadata and initialization, permissible external dependencies, and unknowns. `EPSILON2` is 4 source-owned DATA bytes at VA `008F4BD8` only in the `python tools/recovery_data.py` path; the legacy mixed build still takes the value from opaque. Reference verification of a bounded edit and call is described in [SOURCE_DATA.md](../../../recovered/SOURCE_DATA.md); this is not an independent math subsystem.
- Manifest reports 2 982 862 ASM-reassembled and 14 396 opaque indexed instruction bytes **before Pascal layer replacements**. These figures overlap subsequent installed layers and are not disjoint shares of the file. Resources, RTTI/VMT, globals, init, and unindexed regions still require separate ownership attribution.
- [network-unindexed.json](network-unindexed.json) — 96 named Indy/ScktComp IDR entries without a frozen index start entry. These are audit hypotheses, not proof of extent, ownership, uniqueness, or credit.

## Next Priorities

1. Cross-reference the full physical EXE map with proven source-owned intervals, resources, metadata, data, and still-unclassified ranges; do not present a share of an incomplete index as EXE completeness.
2. Audit the 80 historical experiment-only bodies and 96 network entries for real bounds, aliases, ownership, and concrete installation paths. Modify the index only after a separate audit.
3. For coupled subsystems, close retained data, VMT/RTTI, globals, initialization, and native calls, then execute explicitly scoped source-edit and runtime stages. Separately document permissible OS/third-party dependencies and game assets.

## Reproduction

From a clean checkout of the specified base with all tracked files present:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/native-index-audit-20261116/sources/inventory.py
```

The script reads manifest, ledger, PROGRESS, and tracked source files, computes SHA-256 over actual working-tree bytes, checks VA uniqueness and readiness links, and writes results only into this directory. [summary.json](summary.json) records hashes of key inputs. The `Source` directory is verified to hold 695 Pascal files. Proofs, historical tests, the game, and full EXE build are not re-run. The network survey is a separate saved input not generated by the script; its sources and limitations are documented inside it.
