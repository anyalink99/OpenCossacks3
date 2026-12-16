# SynEdit 2.0.3 and Script Editor

This layer installs eight methods from the preserved Delphi carrier. Borrowed views of
`TCustomSynEdit`, `TSynEditMark`, `TSynEditMarkList`, and `TSynWordWrapPlugin` operate
on the game's native objects and tables. The layer includes only the bodies listed in
the manifest. Constructing, copying, or destroying objects using carrier sizes,
substituting VMTs, or relocating editor tables is not supported.

The methods cover `DoOnPaintTransient`, `GetWordAtCursor`, `IsBreakChar`,
`GetIsBookmark`, `Notify`, `SetInternalImage`, `SetVisible`, and `WrapLines`. External
calls, borrowed fields, and native data remain pinned to proved addresses.
[Proof and source copies](../../experiments/synedit79-restored-20261120/README.md)

To verify normal compilation of unmodified sources, run from the repository root:
`python decomp/experiments/synedit79-restored-20261120/verify.py`.
The mixed build uses fixed intervals and MAP bindings. To edit, preserve ABI, bounds,
and references, update the affected proof, and build the full EXE per
`CONTRIBUTING.md`. Source-edit and editor behavior verification are pending.

## `LoadNewStyle` Harness (Delphi 7.1, `delphi71-xpvm` Profile)

`SynLoadNewStyleProbe.dpr` is a second harness over the same sources solely for
`TSynHighlighterAttributes.LoadFromBorlandRegistry.LoadNewStyle` (`0x8A1C88`). It builds
with [Delphi71-xpvm](../tools/Delphi71-xpvm/README.md) (official DCC32 7.1 with
deterministic memory layout) and the `tools/Delphi71/lib` library; exports match
`SynLocaleProbe.dpr`, while the `uses` order differs. Because the form of `try..except`
exits in `LoadNewStyle` depends on the compilation order of units preceding
`SynEditHighlighter`, the harness and order are pinned by proof
[synedit-load-new-style-xpvm-20261204](../../experiments/synedit-load-new-style-xpvm-20261204/README.md)
(exception graph profile `d7-except-pop-leave-v1`: `Exit` #7 unwinds the frame via
`pop fs:[0]`). Layers built with `SynLocaleProbe.dpr` (Delphi 7.0) are unaffected by
this harness.

Editing `LoadNewStyle` or units compiled before `SynEditHighlighter` requires a new
paired proof for that package; editing other units in the harness must keep its proof
passing. Source-edit and behavior tests (reading syntax highlighting from the Delphi
4/5 registry) have not been executed.
