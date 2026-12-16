# Archived Process-Optimization Benchmarks

Baseline revision `1dc86417`. Checks use saved artifacts, historical reports, and a standalone Delphi test. Measurement results apply to these inputs.

## Packages 1, 3, and 2

**1. PE relocation index.** Compared the standard single-image cache against the same cache using `load_indexed_pe` on misses. Both variants executed 492 loads and 372 parses. Across three alternating pairs, 12,537 address and body-byte decisions matched, including 11,479 MAP bindings. Separately verified bases, sections, imports, exports, relocation addresses, and types across all 294 distinct PEs. Tested address mutation, fallback-path type mutation, and corrupted block size. [Measurements](pe.json)

| Median | Standard PE | Indexed PE |
| --- | ---: | ---: |
| Parse and cache lookup | 15.75 s | 1.81 s |
| Archived replay with binding verification | 20.76 s | 6.16 s |
| Peak working set | 139.27 MiB | 102.79 MiB |

**3. Profile.** WPR returned `0x80070032` for CPU/FileIO in file mode and for GeneralProfile in memory; no ETL was obtained. A separate `cProfile` run with the index showed 6.60 s in `MapCache.load`, including 5.06 s in `map_entries`. Inside the parser, each symbol currently searches for its owner by scanning module contributions. Import parsing took 2.37 s. These are inclusive times of a separate profiled run whose binding outputs matched regular runs. [WPR status and profile](profile.json) · [Top profile lines](archive-profile.txt)

**2. Impact of DLL/MAP changes.** One authenticated pair each for `pascal-stock-rtl` and `pascal-camera-presets` was taken from runs `original-1` and `ranges-3`. Compiler inputs matched in both cases while DLL and MAP hashes changed. Across 55 and 29 comparable bodies, address, MAP boundary, body bytes, and internal relocations matched. For 34 additional RTL symbols, no unambiguous boundary could be established this way. Controls detected mutations in body byte, address, MAP boundary, and relocation type with unchanged body bytes. These 84 matches identify candidates for further impact analysis; skipping full proof requires a complete input model including external references and linked data. [Row-by-row check](impact.json)

## Packages 4 and 5

**4. Delphi minimization.** Automatically reduced six edits to a standalone program down to two in 11 compilations. Preserving the observed change between two calls required a named temporary variable and an argument change with return-value compensation. Removing either edit altered the sequence. All variants passed value and call-count checks. [Flags, instructions, and minimal example](delphi.json)

**5. BSim.** Evaluated 20 known matches among 60 candidates across two saved DLLs. The Ghidra 12.1 script used addresses and anonymous identifiers. Identical bytes were excluded per query, and tied scores were ranked by worst place. BSim achieved 20 top-5 hits, 13 of them ranked #1. The name-blind observation-bank heuristic using shared calls and instruction lengths achieved 15 top-5 hits. The sample is based on known MAP names within one pair, and address differences in code could influence selection. BSim setup and search took 15.93 s. [Ranks and scores](bsim.json)

## Archived Part #15

A fourth ordering was frozen before reading receipts: families with positive ready-byte counts come first, preserving predicted bytes/min order within each group. Across 11 snapshots, the top ten were compared against the next accepted receipt. On four snapshots with saved timers, we recomputed probe count to limit, time to first result, and bytes within 5-, 7-, and 10-second budgets.

| Policy | Accepted bytes from subsequent receipts in top ten |
| --- | ---: |
| By size | 181 |
| By readiness | 685 |
| By predicted bytes/min | 507 |
| Ready first, then forecast within group | 507 |

On the four timed snapshots, the hybrid matched the forecast result. Within seven seconds on the `Click` and `SetDown` snapshots, the forecast yielded 3,201 bytes in 36 probes while size ordering yielded 4,943 in 43. These intervals come from saved replays. #15 remains deferred until compared on new families including proof search and compilation. [Full calculation](ranking15.json)

## Reproduction

Run scripts from the project root using Python 3.10 from the recovery environment. Use an active claim for resource-intensive benchmarks. Inputs for PE and BSim come from the `artifacts` directory of a passing `canonical-pe-cache-20261120/verify_archive.py`. Artifact comparisons require saved canonical receipts from both runs. Scripts and input paths are in this directory; temporary DLLs, Ghidra project, and traces are stored locally.
