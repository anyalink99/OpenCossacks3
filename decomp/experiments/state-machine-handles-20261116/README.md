# Game state-machine script callbacks

Eight complete Pascal bodies add 307 unique indexed bytes at `006C39FC`,
`006C3A18`, `006C3A34`, `006C3C08`, `006C4CBC`, `006C4E44`, `006C4E70`, and
`006C4F8C`. The fresh pinned Delphi 7 compile, MAP, complete native and compiler
CFGs, native index extents, borrowed layout, strict relocation identities,
exact replay, and interval ownership are checked in `verify.py`. Retained
methods, stubs, source VMTs and the runtime get no source credit.

The source view preserves the owner tag at `Self+10`, variables at `Self+18`, and
argument list at `Self+1C`. Three clear operations save/restore the owner tag;
execution temporarily writes the requested tag and restores it after the
native method returns. These byte-exact callbacks do not establish exception
safety or ownership of the native state machine. The runtime and handle
validator remain explicit native bindings.

The two neighboring state-handle getters `006C4CE4` and `006C4D10` were
probed but differ by six bytes: native saves EBX for the machine object while
the bounded Pascal source uses EAX. They remain native and receive no credit.

Run `python decomp/experiments/state-machine-handles-20261116/verify.py`
through the shared claim guard. Full EXE and edited behavior are separate
checkpoint stages.
