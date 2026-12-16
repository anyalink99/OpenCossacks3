# Short Named Delphi Methods

On experimental clone state `fe8e046c`, 39 source builds and one snapshot of occupied addresses were tested. Each threshold ran with two worker processes using `--named-only --retry` without reusing prior rejections; timing is one sequential run per threshold. [Per-address results](summary.json).

| Threshold | Addresses selected from MAP | Addresses with check result | Ready bodies | Time, s |
|---:|---:|---:|---:|---:|
| 48 | 91 | 44 | 0 | 9.58 |
| 4 | 124 | 108 | 1 | 9.95 |
| 1 | 124 | 123 | 1 | 10.30 |

Initial selection uses distance to the next MAP boundary, which may include padding. After graph parsing, the scanner checks the actual body length and overlaps against occupied ranges—so two thresholds can select the same addresses yet yield different result counts.

| Ownership size in EXE index | Selected at threshold 1 | With result | Ready | Candidate-check work, process-seconds |
|---|---:|---:|---:|---:|
| 1–3 | 17 | 17 | 0 | 2.47 |
| 4–7 | 3 | 3 | 1 | 0.07 |
| 8–15 | 4 | 4 | 0 | 0.04 |
| 16–47 | 21 | 20 | 0 | 0.91 |
| 48 and larger | 29 | 29 | 0 | 1.94 |
| No single index-established length | 50 | 50 | 0 | 3.09 |

Group times sum work across both worker processes inside trials, including lazy computations; image loading, initial selection, process spawning, and final sorting belong to total wall time. Among the 17 addresses of 1–3 bytes, 13 had empty or constant sources, 4 failed size or ownership checks, and 1 had ambiguous MAP lines (one address failed for different reasons across builds).

`Controls.TControl.GetParentComponent` at `0048ADAC` passed scanning across 14 builds. Fresh compilation with pinned Delphi 7 confirmed source `Result := Parent`, property `Parent`, object field at offset 48, dynamic selector `−14` in both original and DLL, 348-byte class size, full control-flow graphs, and the exact four bytes `8B 40 30 C3`. It returns a reference to the existing parent component using the native `TControl` layout. Testable behavioral edits in-game and a full checkpoint await a separate run. [Proof](proof.json) · [Clone acceptance](acceptance.json).

## Scanner and Reproduction

In the experimental clone, both standard `recovery.py scan` and `--named-only` default to considering bodies with a unique IDR/MAP name pair starting at 1 byte; all other candidates retain the 64-byte minimum, while explicit `--min-size N` sets a global threshold. Image signature search still requires eight stable bytes. In a positive control prior to `BeginDispatch` installation, both default modes found the 4-byte body whereas explicit threshold 48 skipped it. Empty or constant bodies after a calling directive are also excluded from the ready queue. [Control example](control.json).

To reproduce the comparison from the root of a prepared clone under an active claim:

```powershell
python decomp/experiments/named-size-sensitivity-20261121/measure.py --base fe8e046c --snapshot decomp/experiments/named-size-sensitivity-20261121/selection.json --carriers C:/cossacks-deep/.local/wide-fresh --out .local/named-threshold-replay
```

The saved snapshot records the upstream revision and the union of active ranges from the original sync. To freshly prove the installed body, run `python decomp/experiments/named-size-sensitivity-20261121/verify.py`. Scanner code, Pascal layer, and proofs live in the experimental clone.
