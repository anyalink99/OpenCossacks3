# Game template bodies, round 358

One unit per routine, `GB<VA>.pas`, written from instruction-shape templates (see
`decomp/experiments/game-template-bodies-358-20261123`). `sub_<VA>` is the recovered body;
`dep_<VA>` routines are native call boundaries whose empty bodies only compile the call.
Record and class types are borrowed views of native objects at their native offsets.
Behavior edits need a new strict proof, a full EXE and a runtime check (pending).

Global variables `dep_<VA>` stand for native data cells (declared boundaries); string literals are written as text.

Compile-order context: `GB006BCEBC_P2.pas` is an unchanged copy of round 220's RotateLeft unit (sha256 b8676d92...,
no row of this round, its code is not referenced). The carrier compiles it first because DCC32's inline assembler keeps
the operand size of the previous instruction's second operand: RotateLeft's `rol eax, cl` (the native image's last BASM
routine before XDMScript, image order = compile order) leaves the 8-bit size that makes the helpers' `push V` record EDX
as written, which gives the native register allocation (see the experiment README).
