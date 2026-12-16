# One Carrier for Two Linked Families

Compared three invocations of standard `prepare-bindings --last-dependency` on the same forecast and producer receipt. Family #26 holds `ComCtrls.InitToolMenuHooks` (53 bytes); #39 holds `ComCtrls.ToolMenuGetMsgHook` (724 bytes). Both need cells `LastMousePos` and `StillModal`. The pair was described in the [previous archived comparison](../linked-family-replay-20261119/README.md). To measure repeated preparation overhead, we ran #26 alone, then compared two sequential CLI calls against one call passing both ranks. Recorded hashes matched identically across all modes.

## What Gets Reopened

A Python `open` counter logs accesses to four specific files. These are logical file opens (including hashing); the OS page cache may serve them from memory.

| Sequence | CLI processes | Original EXE | Native index | DLL | MAP | Carrier prep, s |
|---|---:|---:|---:|---:|---:|---:|
| #26 | 1 | 1 | 2 | 2 | 3 | 2.213 |
| #26, then #39 in a separate command | 2 | 2 | 4 | 4 | 6 | 4.491 |
| #26 and #39 in one command | 1 | 1 | 2 | 2 | 3 | 2.223 |

Preparation savings alone were 2.268 s for this pair. Both ranks pass via the existing `--rank` flag, one argument per family. One authenticated carrier per process suffices for this pair, needing no cross-process cache. In the historical `related.py` test, both strategies already opened the carrier once per pair, so this saving does not apply to that benchmark.

## Timing and Results

| Sequence | Whole command/chain, s | First / last acceptance, s | Strict probes | Archived bytes | Archived bytes/h |
|---|---:|---:|---:|---:|---:|
| #26 | 2.797 | 2.629 / 2.629 | 1 | 53 | 68,226 |
| #26, then #39 separately | 5.872 | 2.695 / 5.781 | 2 | 777 | 476,325 |
| #26 and #39 together | 3.120 | 2.873 / 2.927 | 2 | 777 | 896,484 |

Combining two ranks in one invocation saved 2.752 s (46.9%). All five uninstrumented runs finished in 3.006–3.246 s combined vs. 5.766–6.127 s split. First acceptance arrived 0.178 s later when grouped, while last acceptance arrived 2.854 s earlier by instrumented-series medians. For a single family, preparation already runs once. The smallest tested group showing a gain is this two-family pair. New source byte credit is 0.

## Verification

* Shifting `FindOptions` by +4 in the 11-body forecast left only `Dialogs.TFindDialog.MessageHook` waiting, while all other ten retained their original proof hashes (exit code 2).
* An invalid receipt SHA256 failed with `Producer receipt differs`.
* For MAP tampering, a disposable carrier copy was created with only the copy's working directory edited in the test receipt. Before tampering, both proofs matched the archive; appending a newline to the copied MAP caused the same call with the same receipt to fail with `Changed DLL/MAP/DCU`.

## Reproduction

From the repository root:

```powershell
$py = '.local/recovery-venv/Scripts/python.exe'
$forecast = 'decomp/experiments/heldout-carriers-20261119/prediction.json'
$receipt = '853241ed969c3040c5854b113708e3845cd7fd8947a9445a19860055cf9d5458'
& $py tools/recovery.py prepare-bindings --last-dependency --forecast $forecast --carrier .local/paired19/12 --receipt $receipt --rank 26 --rank 39
& $py decomp/experiments/shared-carrier-sequence-20261119/measure.py
```

The full benchmark runs sequentially. A separate trace counts file opens. Across five repeats per scenario, first and last strict-probe completion times are logged relative to sequence start; five more uninstrumented repeats run directly via CLI in rotating order. Total duration and bytes/h come from uninstrumented calls. [Raw measurements](results.json).
