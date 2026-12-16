# Pascal Script / CajScript / Innerfuse / RemObjects: Lineage Verification

Date: 2026-11-17. Result: the inspected sources do not establish descent of the
game's `ds* / TDS* / x64_*` from this lineage. No matching version was found;
**0 bytes** recovered, and the accepted ledger and executable project inputs are unchanged.
This is not proof of the absence of any distant or heavily rewritten ancestor.

## What These Names Refer To

The [official RemObjects history](https://www.remobjects.com/ps) links
CajScript → CajScript 2 / Innerfuse Pascal Script 2 → Pascal Script 3 → RemObjects
Pascal Script. These are generations of one project by Carlo Kok. IFPS2 interprets
the program; IFPS3 splits the compiler and the executor of its own bytecode.
In the game, a native machine backend `TX64_*`, instruction encoder,
linker, and executable buffer installer were previously established independently; details are in
the [initial investigation](../script-engine-20261025/README.md).
Architectural divergence is a supporting argument, not standalone proof.
Having helper native callback bridges in a script VM does not by itself
turn it into a matching game backend.

The RemObjects site dates the origin to 2001, whereas the extracted `ifps/history.txt`
lists 1.0 on January 21, 2000, a full rewrite 2.01 on April 11, 2000, and the
renaming of CajScript 2 to Innerfuse in 2.23 on November 6, 2000. These dates
reflect changelog entries rather than independently authenticated release dates.
Standalone CajScript 1.0 was not obtained and was not verified byte-for-byte.

## Obtained Sources

| Set | Scope inspected | Identification result |
|---|---|---|
| IFPS 2.82, history: March 14, 2002 | 19 Pascal/include files, modified copy from Ant Movie Catalog | 0 class names, units, rare markers, or fingerprint strings ≥15 chars |
| IFPS3 1.04 / 1.20 beta3 / beta6 | 46 / 42 / 52 Pascal/include/def files | Same result; limited ZIP provenance confidence, see below |
| Three IFPS3 add-ons from author's site | 4 / 2 / 15 source files | Same result and provenance limitation |
| RemObjects HEAD and 2006, 2009, 2012–2016, 2020 | 9 snapshots from official Git | Same result |
| Entire available Git history | 863 commits, 1,201 unique Pascal/include blobs, 238,230,870 bytes | 0 occurrences of eight rare markers |

This is the volume of inspected source text, not the library size inside the game.
The full-history scan searches for eight markers; full class/unit/string comparison
was performed for 16 selected sets rather than every Git revision.
RemObjects HEAD is pinned at `20c4c18f8b73f9b27cd912751ee3e01070158101`.

Sources: [official Git](https://github.com/remobjects/pascalscript),
[Ant Movie Catalog](https://antp.be/software/moviecatalog/sources), CDX and replay of
`carlo-kok.com/downloads/ifps3/`. Requests, URLs, statuses, and hashes are stored in JSON.
Ant explicitly distributes a modified IFPS2; it is not a pristine original release archive.

**Web Archive limitation:** all six replay responses are readable ZIPs,
but the SHA1 of their bodies did not match the digest in the CDX line. The cause is undetermined.
They are isolated from authenticated vendor comparisons (`identity_proof_eligible=false`)
and used only as pinned text samples for exploratory comparison and compilation.
Even successful compilation does not authenticate their provenance.
Torry returns a login page instead of IFPS3 1.02; UCLA returns HTTP 403.
Neither is represented as downloaded source. Coverage of all historical releases is not claimed.

## Fresh Delphi 7 Compilations

`compile_probes.py` builds a DLL with exports retaining compiler creation,
VM, and `Compile`; for IFPS2, interpreter creation, `SetText`, and `RunScript`.
Exports exist solely for the linker: neither DLLs nor scripts were **executed**. Vendor
sources were not edited, and no extra empty VCL resources were needed.

| Sources | D7 status | Retained MAP symbols | Literal candidates | Structural candidates in game window |
|---|---|---:|---:|---:|
| IFPS2 2.82 / Ant | Success | 93 | 0 | 0 |
| IFPS3 1.04 | Success | 242 | 1 | 0 |
| IFPS3 beta3 | Success | 371 | 5 | 5 |
| IFPS3 beta6 | Success | 381 | 6 | 8 |
| RemObjects 2006 | Success | 515 | 10 | 11 |
| RemObjects 2015 | Success | 553 | 10 | 11 |
| RemObjects 2013 / HEAD | DCC32 process exited with 0xC0000005 without diagnostics | — | Not checked | Not checked |

All literal matches are **4–7 bytes** long: trivial getters/setters and `min`.
These are generic Delphi bodies that also occur outside the target subsystem.
Masked structural candidates likewise fail to establish source lineage:

- 17 bytes of `ErrorType` in IFPS resemble returning a compiler name when the
  string constant and RTL call are masked. Native `0052F5C8` returns `x64 Compiler`;
  shape similarity does not justify binding an IFPS error class to it.
- The longest shape is 45 bytes: `TPSProcedure.Destroy`,
  `TPSRuntimeAttribute.Destroy`, and `TPSProcRec.Destroy` resemble `0051702C`.
  In source this is just freeing one field plus `inherited Destroy`.
  Three distinct RemObjects classes already yield the same shape; native object
  identity and its field links to those classes are not established.
- The rest are collection and field accessors, 7–19 bytes, often matching multiple native VAs.

The literal search uses the fixed historical function index; structural matching scans
only the `00517000..00536300` window. Generated bodies are bounded by MAP and the full
reachable CFG per the existing matcher; verification does not truncate functions at the first RET.
This search is neither a complete comparison of off-index code nor of all unlinked
methods. No candidate passed class/ABI/binding establishment or strict source proof;
therefore none was accepted and source credit is zero.

## Files and Reproduction

- `source-comparison.json`, `all-history.json`: source comparison and history scan.
- `compiled-probes.json`: exact DPRs, compiler commands/logs, DLL/MAP SHA256s,
  and all literal and structural candidates with addresses and references.
- `summary.json`, `verification.json`: pinned inputs and integrity check.
- Original archives, checkout slices, and D7 outputs reside in gitignored
  `.local/pascal-script-lineage-20261117/`; hashes allow verifying them when present.

Commands run under a separate shared resource claim per CONTRIBUTING.md:

```text
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/pascal-script-lineage-20261117/acquire.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/pascal-script-lineage-20261117/fetch_early.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/pascal-script-lineage-20261117/fetch_archived.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/pascal-script-lineage-20261117/compare.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/pascal-script-lineage-20261117/compile_probes.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/pascal-script-lineage-20261117/verify.py
```

`summarize.py` freezes a new report when intentionally refreshing the study;
do not run it instead of verifying saved inputs. This batch installs no
code and requires no new EXE checkpoint. Runtime and source-edit stages were not run.
