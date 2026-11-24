# Template round 42: unit sections with user code, class-method calls, edx passed through

95 bodies (5,285 bytes; 12 entries of the fixed index, 83 outside it), lifted by `tools/d7_lifter` on
2026-11-24 and compiled fresh and proved by this round's `build.py`, round 41's unchanged apart from
names.

- **Unit initialization sections** (`<Unit>.<Unit>`: `sub [InitCount], 1 ; jae @done ; <body>`) and
  **finalizations with user code** (the try/finally frame of round 41 around a body such as
  `FList.Free`), from `gen_init.py`: the body is lifted by the branch lifter into the unit's
  `initialization` or `finalization` section; AnsiString globals cleared after the body are declared
  as in round 41. The counter is bound by counter_binding.
- **Class-method calls on class references** (`TX.Register(TY)`: eax holds a VMT pointer, no
  allocation flag) are written as calls through a class-reference variable of a stub class with a
  `class procedure`, bound like constructor class references.
- **Virtual calls with the VMT in ecx** take the value already in edx as their first argument: the
  compiler loads the VMT into edx unless edx holds an argument.

Out-of-index routines are working-index deferred candidates that IDR names as unit sections or game
routines; the exactly reproduced compiled body fixes the extent.

    python decomp/experiments/game-template-bodies-42-20261123/verify.py

Source edits and runtime behavior are pending.
