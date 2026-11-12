# Terrain queries92 proof

25 whole Pascal bodies / 4,569 unique indexed bytes, with no outside-index bytes.
The unchanged accepted ownership, MAP, complete CFG and relocation checkers are
used directly. No ignored spans, partial-byte credit, ASM, identities, source
initializers, VMTs or boundary stubs are installed or counted. Historical verifier
entry points are not called from this experiment.

`verify.py` freshly compiles the real source, checks all bodies, replays every
link, rejects opcode/truncation/MAP/field/callee/global mutations, checks native
RTTI extents and executes a separate real-source layout probe. The true nested
SmoothAt and its parent are both installed and proved. Their static-link calls,
caller cleanup and parent Self at -4 are checked together.

`global-abi.json` reuses the unchanged typed-vector checker for the original live
X-axis cell. Its source and native HIGHLOW cells, target storage, complete 12-byte
payload and wrong-address/value negative tests are checked. No readonly spans are
passed to the body checker, and source globals earn zero credit.

`edit_demo.py` freshly builds the complete baseline and edited EXEs using the
existing cache, then `fixture.py` executes four installed bodies from each owned
mapped image. It retains the established PE loader and HIGHLOW relocation code.
There are two explicit boundary models (resize and tile result); the integer
range predicate executes unpatched native code. Selected installed bodies are
never patched. The edit affects exactly one field operand in SetWidth. Guards,
stack/FS/nonvolatile registers on readers, byte signs, invalid and edge
coordinates, differing dimensions and the original occupancy Y bound are tested.
This is scoped CPU behavior evidence, not a game/rendering/ownership test.

The 1,105-byte mark propagator and 536-byte cleanup parent were deferred after
bounded source variants. Their private nested drafts are not installed or counted.
SynEdit79 remains deferred. No global binary rescan or cold historical audit was
started for this batch.

Reproduce with `verify.py` and `edit_demo.py` under guarded run, followed by the
repository's full validation route for new installed code. Reports and input
hashes are frozen after LF/whitespace normalization. Existing frozen experiments
are unchanged. See the recovered module guide for APIs and supported edits.
