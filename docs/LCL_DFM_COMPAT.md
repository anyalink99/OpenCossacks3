# Lazarus 3.8 LCL (`x86_64-win64`) DFM & Resource Compatibility Audit

This document audits all 14 Delphi 7 `.dfm` forms and all `.res` binary resource files under `src/`, documents every class/property gap when loading them under **FPC 3.2.2 + Lazarus 3.8 LCL (`x86_64-win64`)**, and describes how [`src/compat/XLCLFormCompat.pas`](../src/compat/XLCLFormCompat.pas) bridges them at runtime without modifying any original `.dfm` files.

---

## 1. Executive Summary

- **Forms audited:** 14 `.dfm` files under `src/game/` (all 14 are 7-bit ASCII text DFMs; 0 non-ASCII bytes, 0 `#nnn` escapes, 0 `*_UTF7` properties in stock files).
- **Resource linking (`{$R *.dfm}` & `{$R *.res}`):** FPC 3.2.2's internal resource compiler (`fpcres`) compiles **all 14 text `.dfm` files** directly into Win64 PE `RT_RCDATA` (`TPF0` binary) resources and links `src/engine.res`, `src/resources/SPIN.RES`, and `src/vendor/synedit/SynEdit.res` with **0 errors and 0 warnings**.
  - On `x86_64-win64` (`LINUX` undefined), **all 14 form units** compile `{$R *.dfm}` (the 4 `.lfm` files — `WinMain.lfm`, `debug.lfm`, `frmConfig.lfm`, `frmAIXEditor.lfm` — are only selected under `{$IFDEF LINUX}`).
- **Stock Lazarus 3.8 LCL failures (verified empirically without `XLCLFormCompat`):**
  1. **`debug.dfm`** — `EReadError: Error reading PopupMenu.AutoHotkeys: Unknown property: "AutoHotkeys"` (`TPopupMenu.AutoHotkeys = maManual` is not published in LCL `Menus` and not in LCL 3.8's built-in `PropertiesToSkip`).
  2. **`frmAIXEditor.dfm`** — `EReadError: Error reading lbErrors.BevelKind: Unknown property: "BevelKind"` (`TCustomListBox.BevelKind = bkFlat` is missing from LCL 3.8's `PropertiesToSkip`, even though LCL 3.8 registers `BevelKind` on `TCustomEdit`, `TCustomComboBox`, `TCustomListView`, and `TCustomPanel`).
  3. **`frmConfig.dfm`** — `EClassNotFound: Class "TTntPageControl" not found` (and 6 more `TTnt*` classes — 20 child component instances total — when `TntUnicode` is not linked/registered under Win64 LCL).
  4. **`WinMain.dfm`** — requires `TApplicationEvents` (provided and registered by `src/compat/AppEvnts.pas`, and also registered by `XLCLFormCompat`).
- **Properties absent from LCL 3.8 RTTI but skipped by LCL's built-in `PropertiesToSkip`** (only when using `LResources.CreateLRSReader`; a raw `Classes.TReader` would still fail without `XLCLFormCompat`):
  - `TForm.OldCreateOrder` (all 14 forms)
  - `TForm.TextHeight` (all 14 forms)
  - `TControl.DesignSize` (7 forms: `TPanel` / `TForm`)
  - `TCustomTrackBar.ThumbLength` (`dbgctrl.dfm`, 8 instances)
  - `TCustomEdit.BevelInner`, `TCustomEdit.BevelOuter` (`frmScriptFieldsList.dfm`)
- **Delphi binary/custom properties confirmed working natively in Lazarus 3.8 LCL:**
  - `TImageList.Bitmap = { 494C... }` (Delphi 7 `SIG_D3` `'IL'` image list streams in `frmAIXEditor.dfm` -> 11 `16x16` icons; `frmDWSDebugger.dfm` -> 6 `16x16` icons) decode cleanly via `TCustomImageListResolution.ReadData`.
  - `TStringGrid.ColWidths = ( ... )` (`frmAIXArgsEditor.dfm` -> `(23, 95, 87, 130)`; `frmAIXVarsEditor.dfm` -> `(23, 182, 112)`) decode cleanly via `TCustomGrid.DefineProperties`.
- **With `InstallLCLFormCompat`:** **14 / 14 `.dfm` forms** load cleanly into Lazarus 3.8 LCL with **0 exceptions** and **0 recovered errors**, plus full RFC 2152 `*_UTF7` decoding support for future/modded TntUnicode forms.

---

## 2. Complete Audit Matrix of All 14 `.dfm` Forms

| # | Form `.dfm` (Bytes / Lines) | Compiled `RT_RCDATA` | Root Class (`.pas` `.lfm`?) | Child Comps | Component Classes in `.dfm` | Stock LCL 3.8 **Errors** (Requires `XLCLFormCompat`) | Non-LCL Props in LCL 3.8 Built-in `PropertiesToSkip` | Special / Binary / Code-Instantiated Notes |
|---|---|---|---|---:|---|---|---|---|
| 1 | `src/game/dbgctrl.dfm` (11,586 B / 528 L) | `TFORMDBGCTRL` (6,897 B) | `TFormDbgCtrl` (no `.lfm`) | 48 | `TGroupBox` (8), `TEdit` (24), `TTrackBar` (8), `TCheckBox` (8) | *None* | `OldCreateOrder`, `TextHeight`, `TTrackBar.ThumbLength` (8×) | All enums (`bsToolWindow`, `fsStayOnTop`, `tmBoth`) valid in LCL 3.8 |
| 2 | `src/game/debug.dfm` (3,206 B / 120 L) | `TFRMDEBUG` (2,200 B) | `TfrmDebug` (`.lfm` Linux-only) | 22 | `TListBox` (1), `TPopupMenu` (1), `TMenuItem` (19), `TSaveDialog` (1) | **`TPopupMenu.AutoHotkeys`** (`maManual`) -> `EReadError` | `OldCreateOrder`, `TextHeight` | `debug.lfm` differs only by omitting `AutoHotkeys = maManual` |
| 3 | `src/game/frmAIXArgsEditor.dfm` (1,472 B / 65 L) | `TAIXARGSEDITOR` (981 B) | `TAIXArgsEditor` (no `.lfm`) | 4 | `TStringGrid` (1), `TPanel` (1), `TButton` (2) | *None* | `OldCreateOrder`, `TextHeight` | `TStringGrid.ColWidths = (23, 95, 87, 130)` loads natively |
| 4 | `src/game/frmAIXEditor.dfm` (59,382 B / 1,329 L) | `TAIXEDITOR` (28,916 B) | `TAIXEditor` (`.lfm` Linux-only) | 125 | `TLabel` (8), `TSplitter` (2), `TToolBar` (1), `TToolButton` (16), `TSpeedButton` (2), `TEdit` (3), `TButton` (2), `TPanel` (5), `TMemo` (1), `TCheckBox` (7), `TListBox` (2), `TMainMenu` (1), `TMenuItem` (58), `TActionList` (1), `TAction` (10), `TImageList` (1), `TSaveDialog` (1), `TOpenDialog` (1), `TPopupMenu` (1), `TFindDialog` (1), `TReplaceDialog` (1) | **`TListBox.BevelKind`** (`lbErrors.BevelKind = bkFlat`) -> `EReadError` | `OldCreateOrder`, `TextHeight`, `TPanel.DesignSize` | `ImageList.Bitmap` (`IL` binary) decodes 11 `16×16` icons natively. `TSynEdit`/`TSynPasSyn`/`TSynEditSearch` created in Pascal code (not in `.dfm`) |
| 5 | `src/game/frmAIXVarsEditor.dfm` (1,878 B / 85 L) | `TAIXVARSEDITOR` (1,204 B) | `TAIXVarsEditor` (no `.lfm`) | 7 | `TStringGrid` (1), `TPanel` (1), `TButton` (3), `TPopupMenu` (1), `TMenuItem` (1) | *None* | `OldCreateOrder`, `TextHeight`, `TPanel.DesignSize` | `TStringGrid.ColWidths = (23, 182, 112)` loads natively |
| 6 | `src/game/frmConfig.dfm` (7,818 B / 289 L) | `TFORMCONFIG` (4,372 B) | `TFormConfig` (`.lfm` Linux-only) | 26 | `TImage` (1), `TBevel` (3), `TPanel` (2), **`TTntPageControl`** (2), **`TTntTabSheet`** (7), **`TTntLabel`** (2), **`TTntButton`** (2), **`TTntEdit`** (1), **`TTntListBox`** (1), **`TTntSpeedButton`** (5) | **7 `TTnt*` classes** (20 instances) -> `EClassNotFound` when TntUnicode is absent | `OldCreateOrder`, `TextHeight`, `TPanel.DesignSize` (2×) | Captions use `#...` localization keys (pure ASCII, 0 `*_UTF7` props in stock file). `TTntComboBox` created dynamically in `frmConfig.pas` |
| 7 | `src/game/frmDMScriptEvaluate.dfm` (3,876 B / 163 L) | `TFORMSCRIPTEVALUATE` (2,567 B) | `TFormScriptEvaluate` (no `.lfm`) | 20 | `TLabel` (1), `TSpeedButton` (1), `TButton` (3), `TCheckBox` (1), `TPanel` (1), `TOpenDialog` (1), `TActionList` (1), `TAction` (4), `TSaveDialog` (1), `TPopupMenu` (1), `TMenuItem` (5) | *None* | `OldCreateOrder`, `TextHeight`, `TForm.DesignSize` | `TSynEdit`/`TSynPasSyn` created in Pascal code (not in `.dfm`) |
| 8 | `src/game/frmDWSDebugger.dfm` (37,658 B / 750 L) | `TFORMDWSDEBUGGER` (18,018 B) | `TFormDWSDebugger` (no `.lfm`) | 39 | `TSplitter` (2), `TPanel` (8), `TSpeedButton` (5), `TCheckBox` (1), `TToolBar` (1), `TToolButton` (8), `TListBox` (2), `TActionList` (1), `TAction` (10), `TImageList` (1) | *None* | `OldCreateOrder`, `TextHeight`, `TPanel.DesignSize` (2×) | `ImageList.Bitmap` (`IL` binary) decodes 6 `16×16` icons natively. `TSynEdit`/`TSynPasSyn`/`TSynEditMark` created in Pascal code |
| 9 | `src/game/frmHelloScreen.dfm` (581 B / 27 L) | `TFORMHELLOSCREEN` (421 B) | `TformHelloScreen` / `TFormHelloScreen` (no `.lfm`) | 1 | `TImage` (1) | *None* | `OldCreateOrder`, `TextHeight` | Class casing differs (`TformHelloScreen` in `.dfm` vs `TFormHelloScreen` in `.pas`); Windows `FindResource` is case-insensitive (`TFORMHELLOSCREEN`) |
| 10 | `src/game/frmMemoEditor.dfm` (1,850 B / 86 L) | `TMEMOEDITOR` (1,183 B) | `TMemoEditor` (no `.lfm`) | 8 | `TPanel` (1), `TButton` (3), `TMemo` (1), `TPopupMenu` (1), `TMenuItem` (2) | *None* | `OldCreateOrder`, `TextHeight`, `TPanel.DesignSize` | `TMemo.Font.Charset = RUSSIAN_CHARSET` supported natively in LCL `Graphics` |
| 11 | `src/game/frmProgress.dfm` (534 B / 25 L) | `TPROGRESSFORM` (380 B) | `TProgressForm` (no `.lfm`) | 1 | `TProgressBar` (1) | *None* | `OldCreateOrder`, `TextHeight` | Clean minimal progress dialog |
| 12 | `src/game/frmScriptFieldsList.dfm` (1,285 B / 57 L) | `TFRMSCRIPTFIELDS` (894 B) | `TFrmScriptFields` (no `.lfm`) | 3 | `TListBox` (1), `TPanel` (1), `TEdit` (1) | *None* | `OldCreateOrder`, `TextHeight`, `TEdit.BevelInner`, `TEdit.BevelOuter` | `TEdit.BevelInner`/`BevelOuter` skipped by LCL `customedit.inc` |
| 13 | `src/game/frmStateMachines.dfm` (3,260 B / 147 L) | `TFORMSTATEMACHINES` (1,975 B) | `TFormStateMachines` (no `.lfm`) | 13 | `TListBox` (1), `TStaticText` (1), `TPanel` (1), `TSpeedButton` (1), `TButton` (5), `TCheckBox` (4) | *None* | `OldCreateOrder`, `TextHeight`, `TPanel.DesignSize` | `TStaticText.BorderStyle = sbsSunken` supported natively in LCL |
| 14 | `src/game/WinMain.dfm` (653 B / 28 L) | `TMAINFORM` (485 B) | `TMainForm` (`.lfm` Linux-only) | 1 | **`TApplicationEvents`** (1) | Requires `AppEvnts` registration (`src/compat/AppEvnts.pas`) | `OldCreateOrder`, `TextHeight` | `HorzScrollBar.Visible`, `VertScrollBar.Visible`, `WindowState = wsMaximized` all valid in LCL |

### Custom & Third-Party Component Audit Summary
- **`TTnt*` (TntUnicode):** Present in `frmConfig.dfm` only (`TTntPageControl`, `TTntTabSheet`, `TTntLabel`, `TTntButton`, `TTntEdit`, `TTntListBox`, `TTntSpeedButton`; 20 instances). `TTntComboBox` is instantiated dynamically in `frmConfig.pas`. No `*_UTF7` properties exist in the stock `.dfm` files, but TntUnicode writes `Caption_UTF7`, `Text_UTF7`, `Hint_UTF7`, `Strings_UTF7`, and `WideStrings_UTF7` whenever non-ASCII text is saved in Delphi 7.
- **`TApplicationEvents`:** Present in `WinMain.dfm` only (1 instance). Bridged by [`src/compat/AppEvnts.pas`](../src/compat/AppEvnts.pas) (which inherits `TApplicationProperties` and calls `RegisterClass(TApplicationEvents)`).
- **`TSynEdit`:** **0 instances** in any `.dfm` file; dynamically created in Pascal code in `frmAIXEditor.pas`, `frmDMScriptEvaluate.pas`, and `frmDWSDebugger.pas`.
- **`TOSW*`:** **0 instances** in any `.dfm` file; used strictly as engine data/graphics/scene objects in Pascal code (`OSWScene.pas` uses `TReader.ReadComponent` separately for scene objects).

---

## 3. Binary Resource (`.res`) Audit

| File | Size | Entries (`Type` / `Name` / `Lang` / `Bytes`) | Linked By | Win64 FPC (`fpcres`) Status |
|---|---:|---|---|---|
| `src/engine.res` | 17,784 B | `RT_ICON #1` (`0x0422` uk-UA, 16,936 B)<br>`RT_GROUP_ICON MAINICON` (`0x0422`, 20 B)<br>`RT_VERSION #1` (`0x0419` ru-RU, 684 B; `CompanyName='GSC Game World'`, `ProductName='Cossacks 3'`, `FileVersion='2.0.0.1199'`, `ProductVersion='1.0.0.0'`, codepage `040904E4`) | `src/engine.dpr` (`{$R engine.res}`) | Links cleanly (0 errors, 0 warnings); `MAINICON` and `RT_VERSION #1` verified via `FindResource` |
| `src/resources/SPIN.RES` | 428 B | `RT_BITMAP SPINDOWN` (`0x0000`, 152 B, 9×6 4bpp DIB)<br>`RT_BITMAP SPINUP` (`0x0000`, 152 B, 9×6 4bpp DIB) | *Unreferenced* (`0` `{$R SPIN.RES}` directives in `src/`; preserved from original Delphi `Spin` VCL sample) | Valid Win32/Win64 `.res` — links cleanly if ever needed |
| `src/vendor/synedit/SynEdit.res` | 1,268 B | `RT_BITMAP SYNEDITINTERNALIMAGES` (`0x0000`, 888 B)<br>`RT_BITMAP SYNEDITWRAPPED` (`0x0000`, 216 B) | `src/vendor/synedit/SynEdit.pas` (`{$R SynEdit.res}`) | Links cleanly (0 errors, 0 warnings) |

---

## 4. How `src/compat/XLCLFormCompat.pas` Bridges Legacy DFMs

Call `InstallLCLFormCompat;` once during application startup (before `Application.CreateForm(...)`, e.g. right after `Application.Initialize` in `engine.dpr`):

1. **Class Registration (`RegisterCompatFormClasses`):**
   Calls `Classes.RegisterClasses([...])` for every LCL control class used across the 14 DFMs plus `TApplicationProperties` and `AppEvnts.TApplicationEvents`.
2. **LCL Skip Registry Extension (`RegisterLegacyPropertiesToSkip`):**
   Calls `LResources.RegisterPropertyToSkip(...)` for the exact properties missing from Lazarus 3.8 LCL (`TMenu`/`TPopupMenu`/`TMainMenu`/`TMenuItem.AutoHotkeys`, `TCustomListBox.BevelKind`/`BevelInner`/`BevelOuter`/`BevelEdges`/`BevelWidth`) as well as defensive registrations for common Delphi 7 VCL properties (`OldCreateOrder`, `TextHeight`, `Ctl3D`, `ParentCtl3D`, `DesignSize`, `ThumbLength`, `Scaled`, `TransparentColorValue`, `PrintScale`, etc.).
3. **Automatic `InitResourceComponent` Hook (`TCompatLRSObjectReader`):**
   Replaces `LResources.LRSObjectReaderClass` with `TCompatLRSObjectReader` (reversible via `UninstallLCLFormCompat`). Every time `TCustomForm.Create` calls `ProcessResource` -> `InitResourceComponent` -> `CreateLRSReader`:
   - `TCompatLRSObjectReader.BeginRootComponent` attaches a per-reader `TFormReaderCompat` instance (re-entrancy safe for nested form creation; skips double-hooking if a caller already attached its own `TFormReaderCompat`).
   - `TCompatLRSObjectReader.BeginComponent` checks `Classes.GetClass(CompClassName)`; if a `TTnt*` class is not registered (e.g., TntUnicode is not linked on Win64), it transparently maps it to its native LCL UTF-8 counterpart (`TTntPageControl` -> `TPageControl`, `TTntTabSheet` -> `TTabSheet`, `TTntLabel` -> `TLabel`, `TTntButton` -> `TButton`, `TTntEdit` -> `TEdit`, `TTntListBox` -> `TListBox`, `TTntSpeedButton` -> `TSpeedButton`, plus 22 additional `TTnt*` controls). If real `TntUnicode` classes *are* registered, they are left untouched.
   - `TCompatLRSObjectReader.SkipValue` cooperates with `TFormReaderCompat` via `SuppressNextSkipValue` so `TStrings` UTF-7 lists (`Items.Strings_UTF7`, `Items.WideStrings_UTF7`, `Lines.Strings_UTF7`) are decoded in-place without desynchronizing the binary stream.
4. **Standalone `TFormReaderCompat` Hook (`OnPropertyNotFound`, `OnError`, `OnFindComponentClass`):**
   - Decodes RFC 2152 / TntUnicode `*_UTF7` scalar properties (`Caption_UTF7`, `Text_UTF7`, `Hint_UTF7`, `Filter_UTF7`, `Title_UTF7`, or any `<Prop>_UTF7` matching a published string/WideString/UnicodeString property) via `DecodeUTF7ToUnicode` / `DecodeUTF7ToUTF8` and assigns the decoded UTF-8/WideString directly to the base property using RTTI. By updating `PropName := BaseName` with `Handled := True; Skip := False`, FPC's `TReader.ReadProperty` exits cleanly without re-reading or skipping the next token.
   - Decodes `TStrings` list properties (`Strings_UTF7`, `WideStrings_UTF7`) line-by-line into `TStrings`.
   - Chains cleanly to any pre-existing `OnPropertyNotFound`, `OnError`, and `OnFindComponentClass` handlers and optionally records per-load statistics (`SkippedProperties`, `Utf7PropertiesDecoded`, `ClassesMapped`, `RecoveredErrors`) and diagnostics.
   - Optional `IgnoreUnknownErrors` mode enables graceful `OnError` recovery for third-party/modded `.dfm` files.
5. **Built-in Self-Test (`RunLCLFormCompatSelfTest`):**
   Verifies RFC 2152 UTF-7 decoding (ASCII, `+-`, Cyrillic round-trip, implicit non-Base64 terminators, UTF-8 output, UTF-16 surrogate pairs, trailing `+`) and end-to-end synthetic Delphi 7 DFM streaming (`Ctl3D`, `ParentCtl3D`, `OldCreateOrder`, `TextHeight`, `DesignSize`, `AutoHotkeys`, `BevelKind`, `BevelInner`, `BevelOuter`, `ThumbLength`, `TTnt*` remapping, `TApplicationEvents`, `Caption_UTF7`, `Hint_UTF7`, `Text_UTF7`, and `Items.Strings_UTF7`).

---

## 5. Verification Log (`x86_64-win64`, FPC 3.2.2 + Lazarus 3.8 LCL)

- Unit compilation:
  ```text
  python tools/build_win64.py --out-dir .local/build_win64_a27 src/compat/XLCLFormCompat.pas
  -> SUCCESS (errors=0, fatals=0, warnings=0, notes=0)
  ```
- Self-test (`RunLCLFormCompatSelfTest`): **15 / 15 checks PASS (0 failures)**.
- Full 14-DFM streaming test (`LoadDFMFileIntoComponent` with `InstallLCLFormCompat`): **14 / 14 OK, 0 failed, 0 errors**.
- Full resource link test (`{$R *.dfm}` for all 14 forms + `engine.res` + `SPIN.RES` + `SynEdit.res`): **14 / 14 forms + all 6 named/version resources verified via Win64 `FindResource`**.
