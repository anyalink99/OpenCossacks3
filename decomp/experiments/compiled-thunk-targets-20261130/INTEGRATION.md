# Integrating compiled-thunk-targets-20261130 (rule module 2, optional)

> Wave 8 (META, 2026-12-01): rebased on origin/main bd75a9cf9 and re-proved on the scratch ROOT `C:/Temp/w8m/s`; the
> current steps, order, pins tools and expected bytes are in `.local/wave8/META/proposal/INTEGRATION.md`. The
> owner approved this family on 2026-12-01; the scratch numbers below are DATA7's (base d80890d93).

Install only if the owner accepts binding rule v1 (README.md). Proposal by DATA7 (wave 7), proved on the scratch
ROOT `C:/Temp/d7/s` only (HEAD d80890d93; DATA6 A/B/C, class-metadata-witness-3, compiled-interface-declarations
and compiled-subtable-placement installed first). Nothing in the repository was changed; nothing was claimed.

## What it adds (scratch)

18 thunk `jmp` operands of 9 classes, **72 B**: TComponent, TGraphic, TPicture, TComboBoxExEnumerator,
TTntAction, TTntCustomComboBox, TTntCustomListBox, TTntHintAction, TTntSpeedButton (targets such as
`TComponent._AddRef`/`_Release`, `TInterfacedPersistent._AddRef`/`_Release`, `TPicture.LoadFromStream`,
`TComboBoxExEnumerator.Clone`, bound through the installing layers fast-classes-103, fast-rtl-123,
stock-rtl-property, vcl-142, fast-vcl-109). 15 placements, 4 layers, 4 chunks under
`decomp/recovered/compiled_thunk_targets_30/`. Inventory `inventory-S.log` 5,541,479 -> `inventory-T.log`
5,541,551 (+72).

Of the 60 operands that compiled-typeinfo-tails refuses as `unbound branch target`, the other 42 stay refused:
the installing function is a game-template body whose MAP public is a stub name (e.g. `sub_0046E75C` in
game-template-bodies-37, `BeginRead` in -258), so the symbol differs; or no unique installed function sits at the
target (TPersistentObject's `QueryInterface/_AddRef/_Release`, installed outside a recovered layer). At the older
base edd9282b0, before DATA6 family 1 was installed, the rule bound 66 operands (264 B) on the dev scratch; at
d80890d93 family 1 owns most of them through its own entry bindings.

## Steps (integrator, under the normal claim, only after the owner's decision)

1. DATA6 family 1 installed; copy the directory (LF; no proof.json).
2. Fresh guarded inventory INV.
3. `python decomp/experiments/compiled-thunk-targets-20261130/tests.py` (5 tests), then
   `python decomp/experiments/compiled-thunk-targets-20261130/discover.py INV --check --workers 6` (no `--cache`:
   the detailed MAPs are needed; about 2 minutes). If the base moved, run without `--check`, review
   (`--report FILE`), and regenerate the pins with
   `python .local/wave7/DATA7/tools/pins_rule.py ROOT compiled-thunk-targets-20261130`.
4. Claim and install:

   ```
   python tools/recovery.py claim --actor NAME --task "Thunk target binding rule v1 (compiled-thunk-targets-20261130)"
   python tools/recovery.py run --claim ID --batch decomp/experiments/compiled-thunk-targets-20261130/recovery-targets.json -- python decomp/experiments/compiled-thunk-targets-20261130/verify.py --install --workers 6
   ```

   verify.py compiles the 4 paired layers and every installing layer named by a placement afresh.
5. Register the adapter at the very top (`.local/wave7/DATA7/registration-DATA7.py.txt`, prefix
   `compiled_thunk_targets_30/chunk_`).
6. Fresh guarded inventory: +72 B. Ledger and SOURCE_DATA.md (the rule and its soundness argument).

## Scratch evidence (`.local/wave7/DATA7/evidence/`)

`tt-tests.log`, `tt-discover.log`, `tt-pins.log`, `tt-install.log`, `tt-view.log`, `tt-discover-check.log`,
`inventory-T.log`, `proof-tt-scratch.json`. A first run (`run1-rules/`) took the same 18 operands with targets
"every VMT with an unowned byte"; the shipped discover.py narrows targets to VMTs with an unowned thunk operand
(same result here, fewer compiled layers). Both rule families were peeled off the scratch manifest
(`tools/uninstall_tt.py`, `uninstall_stp.py`) and installed again from the shipped files.
