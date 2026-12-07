# Initialized DATA globals, batch 27 (IG20 code + `pchar` binding): BuildVersion and UtilWindowClass.lpszClassName

Owner decision DATA7 Q2 (typed constants: DATA cell + CODE literal from one declaring-layer compile), Q-DATA9-1, and
COORDINATOR Q-LIT14-1 (2026-12-07, `.local/wave13/LIT14/QUESTIONS.md`; extension of DATA7 Q2). Code:
initialized-globals-20-20261205 (IG14 code, cell-mode "off") unchanged except names (prefix `initialized_globals_27_01/`,
scratch path) and one more pointer binding in [plan.py](plan.py), `pchar` (`pchar_match`): a PChar field of a typed
constant whose literal the declaring unit's compile emits in CODE. The native cell must be relocated, the compiled
value lies outside the compiled DATA section in an executable section and holds L > 0 bytes and #0, the native target
[cell] lies in an executable section with the same L + 1 bytes (compared up to and including #0), and no byte of the
target lies in an owned item of the guarded inventory. No thunk binding: lpfnWndProc 0x8F6FD0 stays native.
[tests.py](tests.py): 7 tests (acceptance, different text, owned target byte, value in compiled DATA, non-executable,
empty text). The literals are owned by [compiled-literal-pools-11-20261207](../compiled-literal-pools-11-20261207/README.md).

Discover on clone C:/Temp/w14-LIT14 (main 8957e22c6 + the XProjectBuildVersion/SetResultConstants revisions frozen),
guarded inventory C:/Temp/w14-TAILS14-inv/inv-main-ctt75 (5,617,099):
`{"targets": 513, "layers_compiled": 224, "pointer_bytes_by_rule": {"pchar": 4, "literal": 4}, "objects": 2, "fields": 2, "bytes": 8, "pointers": 8, "layers": 2, "mismatch_bytes": 0}`.

| Object | Cell | Bytes | Layer |
| --- | --- | ---: | --- |
| XProject.BuildVersion ('0.0', literal 0x70EF74) | 0x8FA504 | 4 | pascal-game-template-bodies-XProjectBuildVersion-20261207 |
| UtilWindowClass.lpszClassName ('OSWUtilWindow', PChar 0x577D98) | 0x8F6FF0 | 4 | pascal-game-template-bodies-UtilWindowClass-20261205 |

Pending: source-edit/runtime stages; full-EXE checkpoint (integrator).
