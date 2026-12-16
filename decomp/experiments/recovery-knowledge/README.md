# Observation Bank for Pascal Recovery

From the checkout root, run Python from the configured recovery environment. The commands below refer to it as `python`.
The [registry](../../../recovery/knowledge.json) links addresses to verifiable reports, sources, and refusal reasons.
Queries use the current local ledger. Selecting new work still requires the standard sync and claim flow.

## Batch Selection

DCC32 7.x can read an uninitialized node byte: for `SynEditHighlighter.LoadNewStyle` (008A1C88, exit #7 in `leave` form), code generation depends on preceding compilations in the same process (`uses` order in the build carrier's `.dpr`) and on heap layout under ASLR. The owner-approved remedy is searching the `uses` order in our own carrier `.dpr`: this is build configuration, not source text; random selection across repeated builds (A7) remains prohibited. In Wave 13, the IDE compiler `DCC70.DLL` and memory manager showed no difference; with stabilized memory placement (a lab copy of DCC32 7.0), the native form appeared only for a tuned order, while natural orders and DCC32 7.1 emit different code. Case `0x553F4C` is context-independent; `0x7059A8`/`0x7059F0` depend on prior `asm` compilation in the same process (below). COMPILER findings (local): `.local/wave13/COMPILER/findings.md`.

### DCC32 7.0/7.1 Inline Assembler Bug: "Phantom" Register Write (`0x7059A8`, `0x7059F0`)

Before each instruction, BASM in DCC32 7.0 and 7.1 clears only the kind byte of the operand descriptors (`0x475A68`; descriptors at `0x4AFAA4`/`0x4AFAD4`/`0x4AFB04`), leaving the size word at offset +8 from the last two-operand instruction. A single-operand `push <memory>` (encoder `0x475F40`) reads this stale size of the second operand. If an 8-bit register size sits there, the opcode reg field (`6`) is translated to `2` (`0x476617`) and recorded as modified `EDX` (`0x476621`). The mask turns into an `EDX` kill on the `asm` statement (`0x4297B1`, `0x4292D4`), and pre-coloring (`0x45CCC9`) spills the parameter out of `EDX` into another register: `mov ebx, edx` appears in the body, while `EDX` becomes a loop scratch register.

Symptoms: an unexplained register-parameter move or `EDX` kill near an `asm` block even though the block itself does not write `EDX`. Condition: the last two-operand `asm` instruction assembled earlier in the same DCC32 run had an 8-bit register as its second operand (`mov al,dl`, `rol eax,cl`, `test al,al`, `movzx eax,dl`, `out dx,al`). An immediate, memory operand, or 16/32-bit register clears the effect. Single-operand instructions do not change the state. Body order in the image matches unit compilation order, so look for the preceding `asm` routine in image order: for `XDMScript` that is `RotateLeft` (`0x6BCEBC`, `mov cl, dl; rol eax, cl`, Round 220). Sources for `CallArgs`/`CallArgs0` remain natural drafts; in Round 358's carrier `.dpr`, an unmodified copy of the `RotateLeft` unit is listed first. This is build configuration (extending the `008A1C88` rule), not a source edit. Earlier checks inspected only the mask byte (which resets on every instruction) and missed the uncleared size word. [Round 358](../game-template-bodies-358-20261123/), EDX analysis: `.local/wave13/EDX/findings.md`.

### DCC32 7.x Register Allocation: Branch Weights (`0x553F4C`)

A candidate's weight is the sum of 256·4^(loop depth) per textual mention (`0x4A5FD0`); inside a `then` branch the weight becomes `w/2+1` (`0x439665`, `0x4396E0`/`0x439736`), inside a `case` branch `w/n+1` (`0x439967`); temporaries are doubled (`0x433F1D`). Sorting is stable descending (`0x433F27`, up to 31 candidates); coloring (`0x45CB80`, selection `0x45CA88`) first assigns registers to the top three by rank, then by demand class. Declaration order breaks exact ties only (`0x439B78`). Thus `if X = nil then Exit;` and `if X <> nil then begin ... end` emit identical branches, but in the second form the entire tail weighs half as much. For `TOSWOSMVectorFile.SaveToStream`, native coloring emerged only by combining an `if fg <> nil` block with a shared loop variable `i` across loops of the same register class (`i` = 9,292 vs. 9,288 for the element pointer). Recipe: dump the rank table, find an ordering with 0 mismatches, and achieve it via natural control structure. [Round 357](../game-template-bodies-357-20261123/), analysis: `.local/wave13/RACOMP/findings.md`.

For direct virtual slots, comparing the game with `editor.exe` on the `phys27` map yields 8,104 bytes after subtracting reserved inherited slots and slots whose method matches the parent. The filter requires a uniquely named VMT, matching class names and sizes across the entire parent chain, `HIGHLOW` on both slots, and an accepted Pascal body. All 8,104 bytes pass body comparison with declared fixups masked. For 712 bytes the bodies are byte-identical and all their fixups are relative and stay inside the method. After an additional byte-sequence uniqueness check across the `CODE` sections of the game and editor, 500 slot bytes remain. Other candidates need independent bindings of `editor.exe` external targets and CFG verification. These numbers describe selection only and add zero established coverage.

Eight `OSWVectorFileObjects` methods at `004FD314`, `004FE168`, `004FFC78`, `00500B58`, `00501420`, `005022EC`, `005034D8`, and `00504308` occupy 29,095 bytes. When searching for a donor, check the count of direct OpenGL client-array control calls. Body `005022EC` has ten `glEnableClientState` calls and ten `glDisableClientState` calls. Delphi 7 with `GLVectorProbe98ac` from the June 2004 edition yields a 972-byte MAP interval for `TMeshObject.BuildList`, and the largest method interval in that unit is 1,072 bytes. The shortest of the eight game methods is 2,248 bytes. In inspected 2005 and 2008 editions, `TMeshObject.DeclareArraysToOpenGL` contains five call pairs and `DisableOpenGLArrays` is split into a separate procedure. A useful next donor must explain repeated call groups and list traversal within a single body. [Pinned Pascal](../../recovered/pascal-fast-script-98ac/GLVectorFileObjects.pas), [2005 edition](https://github.com/svn2github/glscene-trunk/blob/7209e9279728aa650dc91366a05284b74212d2a2/Source/GLVectorFileObjects.pas), [2008 edition](https://github.com/svn2github/glscene/blob/12ab095156e69c38ae27a0daac36d08d5af4d4d9/trunk/Source/GLVectorFileObjects.pas).

In DWS Steam wrappers, taking the address of the first character of a mutable `AnsiString` calls Delphi `UniqueStringA`; this distinguishes it from a `PChar` cast on a `const` parameter. An asynchronous SteamAPI handle is returned as `Int64` in `EDX:EAX`, while some user IDs pass through a hidden pointer to an eight-byte record. Code after the indirect call distinguishes this boundary. Export names and slots are verified against loader assignments. [101 verified wrappers](../game-template-bodies-SteamScript-20261125/README.md).

For eight `TXColorTableInterface` methods, Delphi 7 reproduces both blending branches when vector-function results are passed directly into an external call. The default color is expressed as ratios of byte components to 255, and the last channel pointer sits at unaligned offset `$41` in the packed view. [Source and proof](../game-template-bodies-SkyColor-20261125/README.md).

- In `CreateAVObject`, a typed `Pointer` slot restores the native frame. Match both Delphi `GetModuleFileNameA` aliases via the specific operand and PE import. Four `TResStringRec` records are identified via `SysConst` names across all languages. [Proof](../delphi-sysutils-av-object-20261124/README.md).

- For a `Forms` version with split help handling, two callbacks from Delphi `InvokeHelp` are moved into `DoOnHelp`. Accepted accesses to `Screen` and `Application` confirm their addresses. In `HelpContext`, include the entire `finally` block beyond the old boundary. [Proof](../delphi-stock-forms-help-events-20261124/README.md).

- For `THintWindow.ActivateHint`, the old `ret` marks the end of the cleanup body. The jump to `HandleFinally` and the trailing return together add 14 bytes of provable ownership. See [proof](../stock-controls-hintwindow-activate-20261124/README.md).

- In `ExceptionErrorMessage`, moving nested `ConvertAddr` to an adjacent saved boundary keeps the Pascal body verifiable without altering Delphi link order. For duplicated import aliases, retain both named thunks in the fresh MAP. [Proof](../delphi-sysutils-exception-message-20261124/README.md).

- In `SysUtils.InitSysLocale`, a `PChar` / `Cardinal` variant record reproduces the Delphi 7 stack slot for the pointer. For ambiguous `GetThreadLocale`, use the pinned call from `SysUtils.ConvertYearString` and a separate PE IAT check. See [proof](../delphi-sysutils-locale-initializer-20261124/README.md).

The Delphi startup table locates calls to `InitResStrings`, `InitResStringImports`, and `InitImports` without scanning the whole EXE. For `SysUtils`, two tables bind independently through `ExceptMap` and `ErrorMap` in the finalizer and through `GetMonthDayNames` and `FormatError`. Excluding destination arrays eliminates duplicate descriptor cells. [Proof](../delphi-sysutils-resource-import-storage-20261124/README.md).

For three-word `InitImports` tables, exclude destination cells when searching for sources. In `Dialogs`, they already hold pointers to the same descriptors before initialization. When a NASM block boundary splits a `DWORD`, both halves are derived from one Pascal address and verified by joint substitution. [Verification](../delphi-dialog-resource-import-storage-20261124/README.md).

For the `Dialogs.Initialization` import table at `00440F9C`, all 15 destination slots can be determined from the already-accepted `Dialogs.CreateMessageDialog`. Operands `+246` and `+1140` point to `ButtonCaptions` (11 pointers from base `008F3644`), and `+755` points to `Captions` (four resources from base `008F35F0` plus trailing `nil`). The loader iterates 11 elements first, then 4, each array in reverse order. All 15 addresses matched. In the next batch, separately prove the resource descriptors, the third `DWORD` of each entry, and 184-byte recovery after substitution. [Accepted consumer](../library-dialog-tables-20261121/proof.json), [initializer](../delphi-unit-import-tables-20261121/proof.json).

For `Variants.NegateAny`, the binding is confirmed by the call to accepted `_VarNeg` and loading `ChangeAnyProc` from the cell written by the initializer. A named MAP links both the callback and its slot. The full body keeps the `Dest` reference in `EBX` across calls. [Verification](../variants-negate-any-20261124/README.md).

`InitResStrings` and `InitResStringImports` tables recover after inverting all original entries. Array base comes from the accepted finalizer; member order and offsets come from Pascal and a fresh MAP. Resource texts and relative offsets distinguish identical `Menus` captions. With extra indirection, check the single relocatable cell in the writable section. For `Buttons` and `Dialogs` tables, the addresses of each destination array remain to be proved. [Verification](../delphi-library-resource-table-storage-20261124/README.md).

In `IdComponent`, the `finalization` section contains only comments, yet the compiler frees the `IdStati` array. Nine source resources are confirmed by the accepted initializer, full address range, and `FinalizeArray` call. Adding a tenth status in an isolated DLL increments both the load count and the number of freed elements. [Verification](../indy-status-array-finalization-20261124/README.md).

For `Next`, the address is determined by two calls to accepted `ExtractFilePathNoDrive` and five calls to `Next` within the same parent procedure. Both short jumps lead to returning the initial pointer from a stack slot. The external call is identified via MAP and IDR as `SysUtils.AnsiStrScan`. [Verification](../sysutils-relative-path-token-20261124/README.md).

In `TBitmap.Assign`, the first eight extra bytes are explained by a `FreeContext` call with `Self` in `EAX`, independently confirmed by the already-accepted `FreeContext` procedure. The rest matched Delphi 7 source, including reference counting and exception handling. [Verification](../stock-graphics-bitmap-assign-context-20261124/README.md).

`TWinControl.UpdateShowing` lacks an entry in the named index. Accepted `UpdateControlState` calls it at operand offset 55. Profile `d7-except-sparse-case-v6` verifies all branches, including exception re-raising. [Verification](../stock-controls-update-showing-20261124/README.md).

In the old `MouseDown` probe, the length difference 661 vs. 663 hid a behavioral difference. Up to offset 583 instructions match. In the original EXE, hit-testing the editor margin omits adding two pixels, then the handler independently checks a flag and the right button. With this edit to source 2.0.6, the full CFG matched. [Verification](../synedit-gutter-mouse-state-20261124/README.md).

The names `TPersistent.Destroy` and `TMemoryStream.Destroy` were swapped in the old `terra-classes-20261116` report. Establish the true owner via name, size, and `Destroy` slot of both VMTs, then check where the call with `Self` leads. Fixing bindings of the two previously credited destructors remains open and does not change the `RemoveFixups` gain. [Verification](../stock-classes-persistent-remove-fixups-20261124/README.md).

In `Forms`, the `WindowClass` structure can be identified via the full `TWndClass` initializer, two relocations, and the `TApplication` name. Historical label `sub_0047B500` is refined by the call after the `IsLibrary` check in the application constructor. [Verification](../stock-forms-application-window-class-20261124/README.md).

For `Classes.IsUniqueGlobalComponentName`, the callback address is confirmed by two neighboring global objects. The accepted `Classes` initializer and `ResetSyncEvent` mark the boundaries, with exactly one pointer `IsUniqueGlobalComponentNameProc` between them in the MAP. For string methods with an already-installed DCU, standard slot replacement applies. [Verification](../stock-classes-names-and-string-items-20261124/README.md).

If the only disputed binding in a class check points to `SysInit.PtrToNil`, verify whether the test project explicitly retains the class. In `TntProbe112`, the `Refs` array retained `TTntForm`. A project with only `TntApplication` let the linker reproduce the original `nil` reference, independently confirmed by the accepted TNT handler. [Verification](../stock-tnt-message-dispatch-20261124/README.md).

Accepted `RealOp` calls private `_VarToDouble`. Two `case` tables cover Variant types and their by-ref representations. Both currency branches divide by `Single(10000.0)` placed immediately after the body on a four-byte boundary. The previously established `VarCopy` group also bounds `VarCopyNoIndDeep`. [Proof](../stock-variants-double-deepcopy-20261124/README.md).

Identical 79-byte graphs in `_VarFromPStr` and `_OleVarFromLStr` allow a false match. The triple of calls `WStrFromLStr`, `_VarFromWStr`, `WStrClr` uniquely selects the OLE conversion with a temporary `WideString`. In `VarCopyByRef`, the `case` table belongs wholly to one body. The span between accepted `VarCopy` and `VarCopyNoInd` anchors its short helpers. [Verification](../stock-variants-byref-ole-copy-20261124/README.md).

For `VarCompareAny` and `VarCompareRare`, the old source-version hypothesis is retired. Carrier `stock-variant-operators` retains private implementations from `C3StockVariants.pas`. All six named comparison operations pass different constants and call shared `VarCompare`, confirming its VA even without an IDR name. Two independent source compilations produced identical comparison graphs. [Verification](../stock-variants-comparison-20261124/README.md).

`Forms.cUseAlpha` and `cUseColorKey` form the sole aligned pair of `(0, 2)`, `(0, 1)` tables in writable sections of the original binary without internal relocations. MAP names pin the order. Five dynamic IMM32 pointers are confirmed by distinct operands of accepted `Controls.InitIMM32`. [Verification](../stock-forms-controls-window-attributes-20261124/README.md).

The `Classes` finalizer passes `SyncList` to `FreeAndNil` at operand `+116`. On `WakeMainThread`, three relocations at offsets 0, 2, and 4 belong to one `TNotifyEvent` record; two event words are bound by accepted `HookSynchronizeWakeup`. For duplicated Win32 imports, the exact entry point is chosen by an operand of a previously accepted call with the same PE name. [Verification](../stock-classes-thread-dispatch-20261124/README.md).

In `fast-rtl-123`, the `Classes` initializer confirms `GlobalNameSpace` at operand `+63`, `RemoveGlobalFixup` confirms `GlobalFixupList` at `+9`, and `IsDefaultOrdProp` selects the `GetOrdProp` overload at `+17`. Binding semantics transfer after re-matching the shape and running a full byte-exact replay of the donor body. [Verification](../stock-classes-component-fixups-20261124/README.md).

In carrier `official-vcl-130`, `TFileFormat` identity is established by a self-addressing 16-byte record RTTI descriptor with managed strings at offsets 4 and 8. An indirect reference to `Forms.Application` can use the accepted application initializer and the single data cell relocated to the variable. [Verification](../stock-vcl-stream-window-graphics-20261124/README.md).

For `Classes.TClassFinder.Create`, full shape first appeared in `VCLProbe130` with prebuilt `Classes` DCU. The same code in `fast-rtl-123` has MAP lines for `Classes.pas`. For `RegGroups`, the address in the new carrier can be taken by name and checked against the typed initialization record. [Proof](../stock-classes-classfinder-constructor-20261124/README.md).

For unrecovered `SysUtils` `0040D2E0` and `0040D310`, the call graph matches `Next` and `ExtractRelativePath`. Carrier `rtl-relative-path-20261121` emitted 38 and 428 bytes under standard flags, 68 and 498 with local optimization disabled, and 42 and 428 with stack frames enabled. The original EXE has 48 and 438 bytes. All three builds require further evidence to recover these bodies.

In profile `case_finally`, SEH addresses in the two graphs are absolute, so raw JSON graph comparison rejects matching bodies. For `Classes.TReader.ReadPropValue`, standard `prove` checks normalized paths, table, and operands. `NilMethod` is anchored by accepted `TWriter.WriteSignature`'s reference to `TPF0` before the record; record type is confirmed by the `SetMethodProp` argument in the `vaNil` branch. [Verification](../stock-classes-reader-property-value-20261124/README.md).

For `Classes.TReader.ReadComponent`, the shared-cell binding is confirmed by operand `+66` of accepted `CheckSubComponents`. For `ReadProperty`, the `TypInfo.GetPropInfo` overload can be identified via call `+6` in an accepted wrapper and confirmed by strict verification of all ten internal operands of the target procedure. The binding itself adds no bytes. [Verification](../stock-classes-component-properties-20261124/README.md).

`archive-evidence library GLScene` verifies the full hash of historical manifest `6b275dea`. In a separate copy of revision `3494991e`, after `project_manifest.py materialize`, the command confirmed four files of versions `091` and `1000714`, including 37 previously accepted `Geometry` bodies and three `VectorGeometry` bodies. Their bytes are already counted. [Archive evidence](../archive-evidence-20261119/README.md).

For `SynEdit.TCustomSynEdit.MouseDown` in carriers `SynProbe` and `SynGutterProbe`, the full boundary is 661 bytes vs. 663 native; re-probing needs a different verified source revision or compiler flag difference. For `SynEditHighlighter.LoadNewStyle`, native body `008A1C88` is already named via its parent call; exception profiles v3/v4 recognized 1,048 carrier bytes but rejected the original's segment access. [Parent and bindings](../synedit-font-selection-and-highlighter-registry-20261120/setup_owners.py).

For Variant streaming in `Classes`, the dense table of `TReader.ReadVariant` is fully verified by profile `d7-guarded-dense-case-v1`, while `TWriter.WriteVariant` handlers and tables use `d7-except-sparse-case-v6`. DCU conversion functions can be identified by unambiguous runtime name, full CFGs, and address fields of an already-accepted Pascal body. Transfer verifies full native bytes, field types and offsets, and the original report. [Experiment](../stock-classes-stream-variants-20261124/README.md).

Two forms of evidence reduce repeated library body verification. If a carrier reads resources via an indirect cell, verify the cell relocation, all languages in PE, and the matching operand in an accepted function from the same carrier. For `SReadError` in `Classes`, that donor is `TReader.ReadBuffer`, retained by `fast-classes-103`. [Verification](../stock-classes-custom-variant-reader-20261124/README.md).

Nested procedure `ComCtrls.UpdateColumnOrder` receives a pointer to a dynamic array. Immediately preceding the body is a self-addressing `tkDynArray` descriptor whose element type is resolved by another relocation to signed `Integer` RTTI. In `TTabStrings.Put` and `Insert`, separate neighboring RTL tables share identical entries `(0, 4)`; each table's binding is confirmed by placement relative to an accepted donor and MAP names. [Verification](../stock-comctrls-header-tabs-toolbar-20261124/README.md).

For the string overload of `Variants.FindCustomVariantType`, the standard DCU MAP locates the match, and two typed references in the Pascal carrier retain both overloads for a fresh build. Three data addresses transfer via operand offsets of the previously accepted numeric overload after verifying names and all references. The full `finally`-CFG of the string overload is 231 bytes and also supplies a named call target for nested `Classes.ReadCustomVariant`. [Proof](../stock-variant-name-lookup-20261124/README.md).

```powershell
python tools/recovery_knowledge.py --limit 5
python tools/recovery_knowledge.py --dependency 0048D078
python tools/recovery_knowledge.py --candidate 004489B0 00459E98 0046BEB8
python tools/recovery_knowledge.py --waiting-on tx64.resolver.pointer-counter-allocation
```

The first command ranks historical failure targets by count of distinct Pascal units, then by count of distinct consumer addresses still absent from the local ledger. For the legacy VCL format, entries with a single native candidate and confirmed target address in saved references are included. Reports with repeated observations of the same consumer cast one vote. A failure record reflects state at probe time; binding currency and address ownership must be verified separately.

Each card uses the existing catalog and installed Pascal layers. For the three closest accepted examples, it reports the similarity basis, proof path, and available Pascal paths. Similarity may come from class, method, shared branch target, or matching instruction lengths (the latter only combined with another signal). `--json` outputs an array of complete cards.

## Analyzing and Transferring an Attempt

```powershell
python tools/recovery_knowledge.py --diagnose decomp/experiments/tx64-resolver-20261117/deferred.json --va 0052E454
python tools/recovery_knowledge.py --report REPORT_A --report REPORT_B --equivalents
python tools/recovery_knowledge.py --pack REPORT --va VA --source-dir SOURCE_ROOT --producer PRODUCER --needed "What fact will allow resuming work" --fact FACT_KEY --out decomp/experiments/BATCH/draft
python tools/recovery_knowledge.py --draft decomp/experiments/BATCH/draft/draft.json --waiting-on FACT_KEY
```

Pass paths relative to the repository root. The diagnose command prints a lesson when the refusal reason and (if set) first-mismatch type match a registry entry, pointing to a concrete prior example.

To compare variants, pass standard reports in `pins.binary_sha256`, `sources`, `functions`, or `deferred` format. Distinct source hashes are grouped when file list, recorded context, VA, compiled VA, body and reference bytes, address fields, recorded bindings, and refusal reason match. Different paths to the same report or re-running one probe do not establish source difference. `bindings_recorded` indicates whether binding details are present. Without a full address-field graph, comparison is skipped. Equivalence is bounded to saved observations.

Exporting requires a report with a single selected failure entry at the VA, source hashes, and a clean tracked version of the producer. Export checks hashes, saves declared PAS/DPR/INC files with their original path layout, compilation context from the report, commit, and producer hash. A new destination directory is required. On later integration, add the `draft.json` path to the registry's `draft_bundles` list and include the draft directory in the same commit so the next clone receives it via normal sync. Undeclared producer dependencies remain outside the snapshot. For legacy TX64, the registry references already-saved sources directly and independently checks their hashes.

## Editing a Shared Declaration

```powershell
python tools/recovery_knowledge.py --changed decomp/recovered/pascal-fast-classes-103/Classes.pas
python tools/recovery_knowledge.py --changed decomp/recovered/pascal-fast-classes-103/Classes.pas --verify
```

The first command lists direct consumers of the file across installed layers, their accepted VAs, and registered verifiers. The second runs each verifier once with standard arguments and stops on error. For expensive work, invoke it inside a normal guarded run. When changing shared compilers, checkers, or implicit dependencies, project rules define verification scope; the full checkpoint remains a separate stage.

## What Was Verified

- Known-answer check `python decomp/experiments/recovery-knowledge/known_answer.py` runs three fresh compilations in separate `.local` subdirectories. Original `Execute` and the parenthesized variant matched in code and address fields. Changing an event field caused the expected failure on `Execute` while neighboring `Update` stayed matched; diagnostics pinpointed field offsets. The modified source bundle passed hash-verified reload.
- For shared `Classes.pas`, the current project reported five layers and three verifiers; all three passed, verifying 2, 15, and 129 previously accepted bodies respectively.
- In the VCL snapshot, target `0048D078` has three consumers across `Buttons`, `ComCtrls`, and `StdCtrls`, which can be inspected before acquiring the next claim.
- On a new batch, measure accepted unique bytes per hour from selection to installation, first-probe pass rate, and actually skipped retries. This experiment used previously accepted bodies and historical failures.
