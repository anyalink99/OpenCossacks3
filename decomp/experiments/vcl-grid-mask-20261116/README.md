# Local grid and masked-input recovery — 16 November 2026

This batch installs 71 complete original Pascal bodies: Grids 54 /7,267 indexed bytes and Mask 17 /3,434 indexed bytes. Total: **10,701 unique indexed bytes**, plus **213 bytes outside the fixed index**, 10,914 full native bytes. The fixed index denominator is unchanged. Source, MAP lines, full CFG, ABI, relocation, exact replay and interval ownership are required for every body. Aliases, stubs, DCU and runtime identities receive no credit.

The existing original source carrier `decomp/recovered/pascal-vcl-142` is reused; no historical Pascal or frozen proof is modified or duplicated. `selection.json` lists installed APIs. The batch is integrated into the local `project.json`, with the prior layers preserved as an unchanged prefix. The user's instruction is **do not push this work**: commits, new proof and ledger additions remain local. Coordination metadata alone is shared to prevent duplicate work.

## API and ownership

Grid APIs include scrolling and axis sizing, cell drawing, keyboard/mouse selection, row/column movement, inplace editing, string-grid access, invalidation and notifications. Masked-input APIs include mask setup, editable-character navigation, validation, character/string insertion and keyboard handling. The actual `Grids` and `Mask` classes and parameter types remain the public source contract, including inherited virtual calls and Delphi managed strings.

Controls, canvases, fonts, editors, grid storage, window/DC handles and managed-string ownership retain their original lifetimes. These are not new standalone owning-record models. Calls into accepted source bodies use explicit MAP/API identities; uninstalled methods retain checked native ABI boundaries. Selected code now comes from Pascal rather than original code intervals.

Native VMT/RTTI, GUI initialization/globals, resources, RTL dependencies, OS calls, handle creation/destruction, and unselected drawing/editing methods remain. Source-owned initialization and data migration are deferred because this batch preserves the exact baseline and has not established replacement object ownership. The next useful stage is an owned grid/editor fixture exercising navigation, resize/scroll, drawing and masked insertion, followed by a demonstrated source edit. This batch does not finish VCL or eliminate the original-image dependency.

## Reproduce and edit

```powershell
python decomp/experiments/vcl-grid-mask-20261116/verify.py
python tools/recovery.py ledger --check
python tools/recovery.py preflight --base origin/main
```

`verify.py` compiles the real original Pascal afresh and checks the full selected bodies. Existing strict ordinary, constructor and scalar-finally checkers are reused unchanged; no new checker or expanded historical test suite is introduced.

For an intentional edit, copy the recovered project, change a selected declaration in `pascal-vcl-142/Grids.pas` or `Mask.pas`, then run `python decomp/decomp.py mixed build --project PROJECT --allow-changes`. Preserve the allowed fixed body shape/size and ABI; validate the changed contract and execute an owned window fixture. Changes to shared original source can affect older installed layers, so this requires an explicit affected-proof audit rather than overwriting frozen proofs.

Fresh exact proofs and the local manifest/ledger checks are completed for this batch. **Aggregate full EXE validation, source-edit demonstration and runtime/window behavior remain pending** for a later authorized integration checkpoint. No full-image or behavior result from an earlier batch is reused as evidence for this changed installed tree.
