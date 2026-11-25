# Template round 77: hand-written agent bodies, register steering and literal objects

73 bodies (22,314 bytes) of game routines, written by hand on 2026-11-25:

- 59 from the seventh agent wave (four agents: routines earlier waves never opened, and small fresh routines);
- 10 earlier agent drafts whose only difference from the native body was register allocation, completed by
  inserting code-free `X := X;` statements: dcc32 counts them as references when it ranks register variables
  (references weighted about x5 per loop level, ebx > esi > edi > ebp, ties to the first declared) but emits no
  instruction for them, so the bytes of the body are unchanged apart from the register choice;
- 4 earlier drafts that prove once read-only literal objects addressed by a relocated operand are bound:
  PChar and WideString literals, and a set constant copied by `rep movsd`
  ([d7_literal_objects](../../toolchain/c3/d7_literal_objects.py): byte-identical whole objects only).

`build.py` is round 76's apart from names and that binding rule (`literal_object_bindings` in the report). As in
rounds 70-76, `targets.json` binds every declared `dep_<VA>` routine and global variable of the units.

    python decomp/experiments/game-template-bodies-77-20261123/verify.py

Source edits and runtime behavior are pending.
