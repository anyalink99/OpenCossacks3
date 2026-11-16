# Unicode UI continuation — 16 November 2026

This layer installs **48 original Tnt Unicode 2.3.0 Pascal bodies**, contributing
**5,435 unique indexed bytes** and **927 outside-index bytes** (private callbacks
and complete cleanup tails). The fixed denominator is unchanged. The original
sources, license and upstream hashes remain in `../../recovered/pascal-fast-tnt-112/`.
`selection.json` lists the complete installed bodies; aliases are excluded.

## API, ownership and dependencies

The layer covers menu captions, shortcut text, hint splitting and delivery,
list-box copying and drawing, wide file wrappers, property-stream callbacks,
action assignment and Unicode text rendering. Pascal declarations and explicit
MAP symbols supply the API. Managed WideStrings retain normal Delphi ownership;
control, application, menu, reader and list references are borrowed native objects.
No owning object is allocated through a borrowed layout view.

Selected bodies, including seven private callbacks absent from the fixed index,
now build from Pascal. Previously accepted Pascal APIs are reused without repeat
credit. Forms.Application, Forms.Screen, SysLocale, VMT/RTTI, interface GUIDs,
Windows APIs, global initialization and unselected methods remain native boundaries.
Their independently checked storage contracts preserve existing lifetime ownership.
Source-owned initialization and owned-window Unicode fixtures are the next useful
step; this increment does not complete the subsystem or eliminate the original EXE.

`wstrcat_contract.py` identifies the retained WStrCat ABI despite different runtime
register allocation. It checks complete CFGs and symbolic traces of all four
source/destination empty/nonempty cases: length calls, allocation, both copies,
replacement ownership, preserved registers and stack. Callees are independently
named WStrLen, NewWideString, Move and WStrSet. The model assumes the standard
nonnegative BSTR lengths and these established callee contracts. This runtime
assembly is neither installed nor credited. `test_wstrcat.py` checks eight positive
paths and rejects ten mutations of stack operations, branches, calls and lengths.
No shared checker or frozen proof is changed.

## Reproduction and proof

Each new body uses a fresh pinned Pascal compilation, MAP source ownership,
complete compiler/native CFG, unchanged strict ABI/relocation replay and interval
ownership checks against every indexed owner, installed layer and accepted range.
Outside-index callbacks are bounded by their complete CFG before the next indexed
entry; padding is excluded. Source text constants and resource cells have explicit
read-only value, source declaration and module identity checks.

Preparation uses the discovery carrier only to make a reviewable expected manifest.
The publication checkpoint recompiles this layer, verifies the frozen proof and
inputs, builds one complete EXE through the authenticated canonical cache, compares
its entire image with the pinned baseline and checks the ledger and historical inputs.

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/unicode-ui-20261116b/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/unicode-ui-20261116b/test_wstrcat.py
python decomp/experiments/network-sockets-20261115/checkpoint.py validate --claim CLAIM_UUID --storage SHORT_OWNED_STORAGE --cache CANONICAL_CACHE --workers 2
python tools/recovery.py publish --claim CLAIM_UUID
```

The existing checkpoint adapter preserves already accepted JPEG compiler sidecars.
Old suites are reused through pinned inputs, not rerun for this batch.

## Editable path and pending stages

Edit the original Pascal modules in `decomp/recovered/pascal-fast-tnt-112/`, then
run `python decomp/decomp.py mixed build --project recovered`. For intentional
behavior changes, refresh the affected proof/profile and use an owned process and
asset snapshot for menu, shortcut, hint, text-rendering and property-stream fixtures.
Normal baseline proof rejects changed behavior by design. Supported source areas
are the installed methods in `selection.json`; new object layouts, initialization
ownership and arbitrary unselected methods need their own evidence.

**Source-edit demonstration and runtime behavior tests remain pending.** Exact
full-image equality does not establish either stage. Deferred candidates and
ambiguous aliases are recorded in `deferred.json` and receive no credit.
