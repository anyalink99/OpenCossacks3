# Template round 115: retries of indexed game routines and editor-form handlers

31 indexed routines (37,438 bytes) written by hand on 2026-11-27 (agent wave 28): game routines that early waves had
attempted without success, now closed with the current prover (large bodies, exception frames, typed constants) and the
compiler rules of waves 25-28, and ten handlers of the game's editor forms (frmScriptFieldsList, frmAIXEditor,
frmDWSDebugger, frmMemoEditor, frmConfig).

`build.py` is round 95's plus the TypeInfo-object rule of round 96. Every body is compiled fresh and proved by the
strict checkers and exact replay. Source edits and runtime behavior are pending.
