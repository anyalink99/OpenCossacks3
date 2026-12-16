# Six References to Previously Accepted Functions

On the archived VCL142 DLL, **6 of 6** pairs were independently confirmed. In the standard prepared variant, two of them already had witnesses. Four additional pairs were closed. Among the remaining 74 targets in the same queue, these rules closed four more. Strict verification on 49 bodies preserved the four original passes covering 315 bytes, with zero additional full bodies or bytes. [Report with instruction addresses, old layers, operands, and the result of each probe](six-results.json).

## Why the Previous Search Stopped

The search in `InstalledWitnesses` selected a layer by compatibility with the VCL142 recipe and required the previous operand at the same address pair. All 28 "target, accepted caller" combinations across these six groups lead to other source layers. In two cases, one of the old callers even happened to match the numeric address in the DLL; that coincidence alone does not certify the pair on a new carrier. Three procedure names were missing from the short IDR used by the initial check. The full IDR map already existed at the baseline revision.

| Target, DLL → EXE | What identifies it on this carrier | Additional to standard preparation |
|---|---|---|
| `00404DE0 → 00406698`, System.@New | Unique name in full MAP, matching address and offset in full IDR, and the same named native boundary in accepted report 3ds-support-47. Four callers have different profiles. | Yes |
| `00404DF4 → 004066AC`, System.@Dispose | Same independent sources. Historical layers were found for 11 callers, but the compiled helper addresses differ there. | Yes |
| `00416554 → 00422298`, EOutOfResources | Start of the Delphi class header 76 bytes before the VMT. Both builds were verified for the unique VMT with matching name, self-pointer, relocations of name and self-pointer pointers, and identical instance size. | Yes |
| `004AF974 → 004839BC`, Menus.TMenuItem.GetParentMenu | Unique MAP and full IDR, plus the named native boundary in accepted unicode-ui-20261116b. The historical TNT carrier had a different method address. Entry point identity is proven. | Yes |
| `004C5724 → 008FC264`, Controls.NewStyleControls | Operand points to a cell referencing a Boolean. Source and initializer in both builds set the variable from the Windows version check result. Verified the unique relocated cell, its contents, and the actual variable `004C6B78 → 00900074`. | Already present |
| `004C5794 → 008FC418`, MultiMon.EnumDisplayMonitors | Operand points to a cell referencing a function variable. The standard proof replays the binding of eight callbacks in InitMultiMonStubs, verifying the import and the unique cell referencing variable `004C6910 → 008FFDCC`. | Already present |

Three named boundaries are checked against Git objects at `837b45adb6b5f42a3c74ab9be7df5e64d8ba4eff`. Candidate native addresses are not extracted to populate the binding table. For RTTI, the name is read from the compiled header, and then the native class is searched independently. For data, the existing verifier procedures run on the archived DLL and pinned EXE. For each of the six derived pairs, shifting either side by +4 was verified to produce no match in the constructed set.

## What Transfers to Other Failures

For a named function, the algorithm searches for a full qualified name match, verifies uniqueness on both sides, and checks an independent historical boundary. For a class header, verification triggers on its byte structure. The rules for the two global variables are specific to their initializers and do not resolve arbitrary global addresses.

Across the remaining 74 pairs from the same forecast, `SysUtils.GetFileVersion`, `SysUtils.GetFormatSettings`, `Classes.MakeObjectInstance`, and `Menus.TMenu.FindItem` were automatically confirmed. This is an additional check on existing data without a separate new sample. Across all 80 original pairs, ten are confirmed, eight of them beyond the prepared variant. Each pair is counted once regardless of consumer count.

The seven consumers of the original six still hit their first errors:

- `Grids.NewStrItem` and `Grids.DisposeStrItem` share one next open pair for a memory operand: `004BD3A4 → 005EF3F0`. Both functions had two open pairs in the original forecast.
- `Graphics.TFileFormatsList.Destroy` and `Forms.TApplication.CreateHandle` require a unique native name for the verified body itself in the standard verifier script.
- `Graphics.TFileFormatsList.Add` stopped at a handler boundary; `Forms.TScreen.Create` stopped at an unsupported segment in the selected CFG check.
- `ComCtrls.ToolMenuGetMsgHook` requires another cell `004C6B10 → 008FFFF0`.

The consumer verifier script was left unchanged. The fuller IDR is used only to establish operand targets independently. Results of the baseline and prepared variants across all 49 bodies were checked against either the error code or the historical full proof hash. Manifest and ledger were not modified.

## Reproduction

From the root of a separate clone, run the command in the verified Python environment. Specify the archived VCL142 path and service claim.

```powershell
$e = 'decomp/experiments/native-dependency-abi-20261121'
python tools/recovery.py run --claim $claim -- python "$e/six_bindings.py" --graph .local/native-abi/graph.sqlite --carrier $carrier --out .local/native-abi/six-results.json
```
