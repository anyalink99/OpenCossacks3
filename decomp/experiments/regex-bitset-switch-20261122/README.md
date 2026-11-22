# RegExpr repetition and matching

The [Pascal unit](../../recovered/pascal-regex/RegExpr.pas) supplies `regrepeat` and `MatchPrim`. The installed bodies cover 3,225 bytes, including 245 bytes of compiler-generated switch data outside the historical index. The existing public execution methods call the matcher through the native instance and retain ownership of the expression buffer, current input, and result state.

Both routines borrow the active `TRegExpr` instance. They use the existing invert-case callback and virtual error handler. The direct dependencies are the admitted `regnext`, the installed `regrepeat`, and the native `System.Move` and `SysUtils.StrLen` interfaces. No new object allocation or VMT is installed by this layer.

The [proof](proof.json) records the MAP, fully covered native and compiled CFGs, exact bit-test encodings, two bounded switch tables, caller and callback evidence, and relocation replay. The dedicated loader contains only the verified bit-test forms used by this pair and uses the original frozen checks for every other profile.

Run `verify.py` under the active batch claim to recompile and reproduce the proof. Under the same claim, `check_installation.py` exercises the production placement callback against poisoned slots. For an edit, change the Pascal routines, regenerate the affected proof, [build the full mixed executable](../../recovered/README.md), and exercise matching through the existing `TRegExpr` API in an owned process. Source-edit and runtime stages are pending.
