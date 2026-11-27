# Template round 114: out-of-index game routines found by the gap map

19 game routines (30,988 bytes) outside the fixed function index, written by hand on 2026-11-27 (agent wave 27). Each
was found by the gap map as a closed control-flow graph from an entry to its returns; the real entry follows the float
constants or data cells of the previous routine, and the extent ends at the routine's terminal `ret`. Most are virtual
methods identified by their VMT slot (TXSkyDome, TXParticleCube, TXThrowBehaviour, TXFormationLogicBase, TImposter,
TXStretchLogicLine, TXCloudsBlock, TXRenderTree, TOSWAnimatedSprite, TXStretchLogicLinesCollection) plus the program's
WinMain helper 008EE5B8.

`build.py` is round 95's plus the TypeInfo-object rule of round 96. Every body is compiled fresh and proved by the
strict checkers and exact replay. Source edits and runtime behavior are pending.
