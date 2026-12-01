# Game template bodies, round 337

One unit per routine, `GB<VA>.pas`, written from instruction-shape templates (see
`decomp/experiments/game-template-bodies-337-20261123`). `sub_<VA>` is the recovered body;
`dep_<VA>` routines are native call boundaries whose empty bodies only compile the call.
Record and class types are borrowed views of native objects at their native offsets.
Behavior edits need a new strict proof, a full EXE and a runtime check (pending).

Global variables `dep_<VA>` stand for native data cells (declared boundaries); string literals are written as text.
