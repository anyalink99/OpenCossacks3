# Imported-data cells: `{$G+}` explains the doubly dereferenced calls

The template lifter could not reproduce calls like the OpenAL wrappers'
`mov eax, [C]; mov eax, [eax]; call eax`, neither with `P^(...)` nor with casts. The cause is a compiler switch,
not a source shape. With `{$G+}` ("use imported data references", the Delphi 7 default), a unit
reads every variable of *another* unit through a DATA cell that holds the variable's address.
The template rounds declared each `dep_<VA>` global in the same unit as the body, and a unit
reads its own variables directly, so the cell never appeared. This probe gives no source credit.

    python decomp/experiments/imported-data-cells-20261123/probe.py

[`results.json`](results.json) holds the numbers. The compile test uses the repository's Delphi 7
(`decomp/recovered/tools/Delphi7`):

| Build of unit `User` reading `AlVars.alFoo` / `AlVars.gInt` | Code |
| --- | --- |
| compiler default | `mov eax, [C]; mov eax, [eax]; call eax` / `mov eax, [C]; mov eax, [eax]` |
| `-$G-` | `call dword ptr [alFoo]` / `mov eax, [gInt]` |
| `-$G-`, `{$G+}` in `User` only | as the default: the switch works per unit |

A runtime package is not needed. A first test built the variable's unit as a package. The
plain build gives the same code, so the package was not the cause.

Census of the native EXE: a cell is a DATA dword whose value points into BSS or DATA, and that the
next instruction dereferences. There are 520 such cells, 2,290 loads through them (850 of them
calls), in 1,005 frozen-index routines. Those routines total 461,855 bytes, counted whole. 383 of
the routines are already accepted, so some proved layers already reproduce the cells. These
counts are an upper bound: a typed constant holding a variable's address has the same shape.

Proving such a body needs two things, both already used by accepted work:
- The variable is declared in a unit other than the body's, and the body's unit is compiled
  with `{$G+}`.
- The prover binds the compiled cell to the native cell after checking that each holds the address
  of the variable bound for it. See `scalar_bindings` in
  [tnt-file-primitives-20261119](../tnt-file-primitives-20261119/file_primitives.py).

The template lifter now does both (`CELLS=1`; see [its README](../../../tools/d7_lifter/README.md#imported-data-cells)). Its first discovery pass proved 36 of the 549 unaccepted routines with foldable cells; they are
credited in [round 30](../game-template-bodies-30-20261123/README.md).
