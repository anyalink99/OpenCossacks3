# From Refusal Diagnosis to Acceptance of Two VCL Families

## Prospective Comparison #15

Before compilation, different families were chosen from the 50-100 forecast-byte range. Among them, the top choice by the standard selector gave two ComCtrls functions. The top choice by dependencies gave one Forms function. Across the full 42-family output, their ranks in the respective lists were 1 and 3. [Frozen forecast](forecast.json)

| Selection | Family | Forecast / accepted | Body checks | Compilations during tuning | Until last family acceptance | Accepted bytes/h |
| --- | --- | ---: | ---: | ---: | ---: | ---: |
| Standard | ComCtrls, menu hook install and uninstall | 71 / 71 | 4 | 1 | 218.95 s | 1,167 |
| By dependencies | Forms.TCustomForm.SetWindowState | 63 / 63 | 2 | 1 | 48.99 s | 4,629 |

Both cases required two probes per body. The first recorded the refusal; after fixing the binding, the second reused the same DLL/MAP. Inside-command setup and verification took 9.65 s and 6.73 s respectively. Families were processed sequentially. The family clock includes evidence search between probes. General process setup and forecast generation lie outside those clocks. From recording the forecast to the last acceptance took 616.49 s, or 782 bytes/h for all work over that interval. Subsequent installation and independent verification are excluded from both rates. Sample size, dependency differences, and fixed order limit generalization. [Refusals, timings, and receipts](results.json)

## Evidence and Ownership Boundaries

For comparison, each family's clock starts before its first compilation. During ComCtrls analysis, general disassembly inspection also showed the Forms body, so the Forms interval does not include the first look at its instructions. In future comparisons, family order should be alternated and each body opened only after its clock starts.

* For ComCtrls, the hook address is confirmed by writing the result of SetWindowsHookExA and passing the same value to UnhookWindowsHookEx. The other address is confirmed by assigning MenuToolBar2 := Self in TToolBar.InitMenu. Installation preserves Win32 calls and original global slots.
* For Forms, the compiler reads the local ShowCommands table using the four-byte index Value. TWindowState allows three values. Three constants from Windows.pas form the sequence 1, 6, 3, which occurs intact exactly once in each image. Passing the result to ShowWindow and linking the parameter to the index were verified. 63 function bytes were accepted; the table remains in the original image.
* For Controls.SetCaptureControl, the independent reader GetCaptureControl returns CaptureControl. For Graphics.InitScreenLogPixels, writing the result of GetDeviceCaps agrees with reads in TFont.Create and InitDefFontData. For each pair, full archive replay passed, while shifting the original address by +4 caused a refusal. Archive bodies are already accounted for. [Both controls](archive-results.json)

## Checks and Replay

The standard command `tools/recovery.py review-refusals` attaches diagnostics to VCL `image_memory` refusals. Previewing `dependency_rank.py --order carrier --json` displays it in each family's checks. Both commands accept `--run-id` and `--receipt` from a compatible `shared-batch-proof-20261118/run.py` execution. For partial replay, add `--replay --from-scenario missing` and the desired `--symbol` to `review-refusals`. In a control run, only Forms.HintGetMsgHook was re-checked, five confirmations were preserved, and Delphi invocations on replay were zero.

For a new batch, `verify.py` uses shared `check_bodies` and saves diagnostics at refusal time. One initial run per family creates DLL/MAP/DCU, while replay requires the SHA256 of the previous result and checks sources, compiler options, and artifacts. To independently verify the current installation, run `verify.py` with no arguments via guarded run. It rebuilds both carriers and checks MAP, ABI, full CFG, relocations, replay, unique ownership, installed layer, and [proof](proof.json). For the two old refusals, `score_archive.py --check` requires the saved producer referenced in `archive-results.json`.

The path for future behavioral testing runs from editing ComCtrls.pas or Forms.pas through project rebuild to hook install/uninstall and window state transition scenarios. A full EXE of this tree, source-edit verification, and GUI testing of these scenarios remain separate stages.
