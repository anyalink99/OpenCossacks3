# RegExpr escape decoder

`UnQuoteChar` is a nested routine in `TRegExpr.ParseAtom`. The existing Pascal source in [RegExpr.pas](../../recovered/pascal-regex/RegExpr.pas) decodes ordinary and hexadecimal escapes. `APtr` is a borrowed cursor into the current expression. The routine uses the existing parent frame and the admitted `HexDig` entry, and reports errors through `TRegExpr.Error`.

The 333-byte fixed extent contains both historical code chunks (277 bytes) and 56 bytes of compiler-generated switch data. The verifier checks three admitted caller sites, the lexical source declaration and MAP bounds, the class's error slot, the exact switch CFG and relocation replay, and ownership of the full interval.

The complete 333-byte extent is installed in the fixed slot from freshly compiled Pascal. The [proof](proof.json) records the MAP ownership, native and compiled control flow, exact switch layout, ABI checks, and paired relocation replay.

Run `python decomp/experiments/regex-unquote-20261122/verify.py` under the batch claim to reproduce the proof. For an edit, update the Pascal source, regenerate the affected proof, [build the mixed executable](../../recovered/README.md), and exercise the escape paths in an owned process. Source-edit and runtime checks are pending.
