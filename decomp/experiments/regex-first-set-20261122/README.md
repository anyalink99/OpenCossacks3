# RegExpr first-character-set optimization

`TRegExpr.FillFirstCharSet` prepares a 32-byte character set in the existing RegExpr object. It borrows the current bytecode and uses the existing invert-case callback, virtual error handler, and `regnext` binding. Its caller remains `CompileRegExpr`.

The [installed Pascal variant](../../recovered/pascal-regex-first-set/RegExpr.pas) keeps the older end-of-line and end-of-program paths and explicitly excludes each entry from a three-character negative set. The [proof](proof.json) covers all 800 bytes in the native slot, including its 163-byte compiler switch. Three independently compared read-only constants remain explicit native dependencies.

Run `verify.py` under its batch claim to rebuild the carrier and replay the proof. `check_installation.py` checks the production callback with a poisoned destination slot. For a source edit, change the named routine in the variant, regenerate its proof, [build the mixed executable](../../recovered/README.md), and exercise first-character optimization through the existing compile and exec APIs in an owned process. Source-edit and runtime checks are pending.
