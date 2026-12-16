# Four Local Checks on 7eb82010

Base `7eb82010d3e7226c116f75f1b3d5e1a51e97e13b`. Ranking uses 11 frozen selection snapshots, the summary uses six saved carriers, and the PE benchmark uses the `ranges-3` sequence from the installer experiment. A standalone test program was used for Delphi.

## Re-probing on a New Fact

For each archive, we store previously seen compiled/native pairs. A confirmed pair appearing for the first time in the next snapshot of the same archive counts as a new fact. The report shows all unique consumers, their bytes, and remaining dependencies. A ranking variant boosts families by the byte count of bodies where such a fact closed the last dependency; when no boost applies, it preserves the order of the current bytes/min forecast. Rankings are recorded before reading acceptance results.

| Ranking | Accepted bytes from next receipt in top 10 families |
| --- | ---: |
| By size | 181 |
| By readiness | 685 |
| By bytes/min forecast | 507 |
| By new fact with prior forecast | 507 |

Four new facts appeared in Forms and Graphics. Each affected two bodies. All consumers still had other dependencies, so the order remained unchanged across all 11 snapshots. The signal is useful for explaining the next action, but a ranking boost was not supported on this sample. [Snapshots and results](ranking.json)

## Paired Delphi Experiment

Tested whether a named temporary variable changes machine code when passing a function result as the first argument. Compared `Combine(NextValue, Limit)` with `Value := NextValue; Combine(Value, Limit)` using pinned Delphi 7 flags. Both programs returned 17 and incremented the call counter exactly once. All seven instructions of `Probe`, including the bytes of both calls, matched. For this form and profile, the second probe can be skipped. [Instruction comparison](delphi.json)

## Impact Across All Consumers

The previous order required 40 strict probes. Preparing known bindings before the first probe produced the same 17 strict results totaling 2,360 bytes in 17 probes. The first historical run failed on all 17 bodies. Final hashes of the full reports matched the frozen ones, and the previous order re-verified ownership against the ledger.

In eight tests, one shared binding was swapped at a time and all bodies of the available carrier were re-verified. This produced 23 transitions from accepted to refused and eight preserved results. The counts sum re-verifications of bodies across different swaps. In every test, exactly the consumers of the swapped pair failed, while hashes of all other proofs remained intact. [Per-body and per-swap report](impact.json)

## Repeated PE Parsing

492 lookups, 295 authenticated compile keys, and 294 unique image SHA-256 hashes. Three repetitions of each mode ran in separate processes with interleaved order. Parse time includes SHA-256 of the read bytes and cache lookup. Total replay time additionally includes reading temporary files and control lookups. Peak memory is the Windows process working set.

| PE cache | Hits out of 492 | Parse & lookup, median | Full archive replay, median | Peak memory, median |
| --- | ---: | ---: | ---: | ---: |
| 0 | 0 | 28.22 s | 35.65 s | 96.8 MiB |
| 1 | 120 | 13.54 s | 17.91 s | 94.9 MiB |
| 8 | 171 | 10.75 s | 13.50 s | 203.7 MiB |

All nine repetitions produced an identical fingerprint: image base, sections, import/export/relocation tables, sampled reads, and relocation queries all matched. Reading mutates the last-section service field and lazy section bounds, while relocation queries append two service fields to the PE object. No mutation of payload data was observed in this replay. A single-image cache delivered most of the savings with no observable growth in peak working set. An eight-image cache sped up parsing by another 2.79 s while adding 108.8 MiB to the median peak over the single-image variant. Impact on the full EXE and behavior of all consumers in the standard builder remains to be checked. [All measurements and mutated fields](pe.json)

## Reproduction

For the first three checks, run `run_methods.py OUT BASE` from the project root using the Python 3.12 interpreter pinned in the carrier producer receipts. The script writes reports into the chosen directory. For PE, run `pe_benchmark.py TRACE CACHE OUT` using Python 3.10 from the previous installer benchmark. In this case, `OUT/images` is recreated and holds temporary copies of authenticated images. `TRACE` is the saved `artifact-timings.json` from the final `ranges-3` run, and `CACHE` is the same canonical cache directory. Use a working claim for resource-intensive runs.
