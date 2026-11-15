# Additional official VCL source110

37 new full Pascal bodies:3512 fixed-index bytes plus34 canonical finally tail bytes.
The exact original Controls.pas and Graphics.pas already installed under
`pascal-vcl-107` remain the editable compilation inputs; this layer extends their
installed subset without duplicating or modifying the historical source.

The source filter rejects scaffolds, ASM, duplicated MAP names and native aliases.
Fresh compilation preserves complete MAP/native CFG boundaries, exact prove_body
and linked replay for every selected function. Original checkers remain unchanged.
`calibration.json` contains proposals, never unconditional bindings. Historical
named ABI and frozen full-source proofs provide zero-credit boundary identities.

`graphics_globals.py` proves native Graphics unit initializer ownership using its
independently named IDR entry, bounded complete CFG, Windows import identities,
stock constants, self-identifying class VMTs and typed allocation/store sequences.
The two same-sized resource-manager allocations retain the exact original source
order. `object_globals.py` reuses the independently inspected InitControls object
allocation contracts developed alongside VCL111. Pointer cells retain native
storage. No initializer/global/DCU/ASM credit is awarded.

## Reproduce

Run `python decomp/experiments/official-vcl-110/verify.py` under the active recovery
claim. The archive retains DLL/MAP/Pascal and full proof. Aggregate image command:
`python decomp/decomp.py mixed build --project recovered`.

Full EXE and behavior/edit demonstration are separate integration obligations;
this source-only increment has not run them. See `decomp/recovered/VCL110.md`.
