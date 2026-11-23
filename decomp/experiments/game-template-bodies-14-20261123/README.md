# Straight-line methods from a symbolic lifter, round 14

174 game and OSW routines (4,430 bytes, all indexed) without branches. `generator.py`
(`gen_meth.py`) tracks what each register holds (Self, the parameters, a field chain, a
global, a constant or the result of a call), and emits Pascal:

- calls become statements, or nested expressions where their result is consumed;
- static calls on Self, on a field or on a parameter become methods of borrowed class views;
- virtual calls (`mov edx,[eax]; call [edx+N]`) become calls of slot `N/4`, declared after
  `N/4` dummy virtual methods so the slot matches;
- stores into fields or globals become assignments.

Types follow use: a value used as an object gets its own class view, otherwise `Integer`,
`Byte` or `Word` by width. Names are placeholders (`F<offset>`, `V<slot>`, `dep_<VA>`).
Calls into unrecovered code are declared boundaries, without credit. Every body is
compiled fresh and proved by the strict `prove_body` and exact replay; 124 lifted
routines that did not compile or did not reproduce were left out.

    python decomp/experiments/game-template-bodies-14-20261123/verify.py

Source edits and runtime behavior are pending.
