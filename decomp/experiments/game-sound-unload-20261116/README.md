# Exact source proof for sound unloading

The target VAs and native callees were read from the pinned disassembly and
cross-checked with the independent native index. `build.py` compiles the Pascal
carrier with the pinned Delphi toolchain, reads its MAP and complete CFG,
checks borrowed class sizes, proves named native boundaries and exact relocation
replay. `verify.py` also checks interval ownership and the installed project
layer. The sound service implementations remain native and earn no source credit.

The five proved bodies cover named-source unloading, whole-library unloading,
named-source preloading, ambient source requests and ambient unloading: 591
indexed bytes. The view types are borrowed; no ownership of a library, sample
list or sound object is transferred. The engine uses the native VMT slots at
`+44` and `+48`; the carrier defines the preceding borrowed slots but does not
install them. Edited runtime behavior is untested, and the full EXE checkpoint
is an aggregate step for the local tree.

`006BC710` and `006BC80C` were probed and deferred because native and compiled
register allocation differ. Neither is in this proof or installed layer.
