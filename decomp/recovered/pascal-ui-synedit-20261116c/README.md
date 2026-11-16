# Editor and Unicode UI recovery, 16 November 2026

This increment installs 77 Pascal bodies: 28 SynEdit bodies /6,369 unique indexed bytes and 49 Tnt bodies /3,717 bytes. The aggregate is 10,086 indexed bytes plus 552 separately reported bytes outside the fixed index. Every selected interval is installed by `project.json`; duplicate shapes and aliases earn no credit.

## APIs and ownership

The editor layer covers selected-text extraction, clipboard copying and availability, unindent, string-list insertion/deletion/exchange/capacity, gutter sizing, font metrics, options and window-message handlers. Use the existing `TCustomSynEdit`, `TSynEditStringList`, and `TSynGutter` Pascal APIs. The isolated `pascal-ui-synedit-20261116c` source copy preserves the original types and changes only two GetSelText line-count expressions to match the native version. The older source directory and its proofs remain unchanged. The changed expressions reproduce the baseline, including its existing line-selection behavior; they are not a behavioral fix.

The Unicode layer covers wide-property streaming, stored text/hints, combo selection, hint-caption extraction, action-link setters and class-owned property/action-change wrappers. Use the original Tnt class and WideString APIs in `pascal-fast-tnt-112`. Property RTTI and named VMT slots resolve otherwise identical wrappers. Every admitted declaration is backed by compiler MAP lines and a complete CFG, not a DCU or an address alias.

Strings retain the Delphi managed-string ABI. Editor lists, fonts, controls, class metadata and GUI objects retain native ownership and lifetime. Clipboard handles follow the source's transfer to the operating-system clipboard. This increment does not make borrowed native objects safe to allocate, copy or free as unrelated records.

## Binary dependencies

Selected code now comes from maintained Pascal and resolves already accepted implementations through explicit MAP/API bindings. The editor's AddChange catch/free/reraise body and RTL StrCat remain native dependencies with complete retained ABI contracts and zero source credit. Clipboard registration is identified by its full source-named initializer and exact literal/import identity. Unicode property streaming retains native class metadata and exception/runtime dependencies.

Native VMT/RTTI, globals, initialization, fonts, resources, runtime helpers, window handles and unselected methods remain. Their lifetime and layout are preserved because this task restores exact code, without a source-owned data migration. Known version differences such as TSynEditMarkList layout were deferred instead of normalizing incompatible bodies. Further work should recover those layouts and initialization under explicit ownership proofs, then exercise real editor and Unicode-control lifecycles on an owned asset snapshot. See each experiment's `deferred.json` for the discovery boundaries; these are not accepted source.

## Reproducible path and readiness

From the configured core Python environment:

```powershell
python decomp/experiments/ui-synedit-20261116c/verify.py
python decomp/experiments/ui-unicode-20261116c/verify.py
python decomp/decomp.py mixed build --project recovered
python tools/recovery.py ledger --check
```

The verifiers freshly compile the actual Pascal, require the fixed selection, complete MAP/CFG/ABI/relocation/replay proof, source ownership and interval exclusion, and exercise 42 focused rejection cases for the new local helpers. The publication checkpoint in CONTRIBUTING.md additionally checks the whole EXE through the authenticated canonical cache and preserves historical inputs.

To develop a selected routine, edit its Pascal declaration in the appropriate source directory, rebuild the carrier and full mixed EXE, and update only affected proofs under a new claim. Exact-baseline verifiers intentionally reject a behavior-changing edit until its new contract is reviewed. Then run an owned editor/window fixture against the new EXE and compare the intended scenario. Supported source surfaces are the selected original APIs; arbitrary layout, owning allocation, initializer or ABI changes are not established by this increment.

Fresh exact source proof and aggregate byte equality are distinct from a source-edit demonstration. This batch's source-edit demonstration, clipboard/window execution, interactive Unicode input and game runtime stages remain **pending**. Historical SynEdit helper tests do not establish those new scenarios. The editor/UI subsystem remains incomplete.
