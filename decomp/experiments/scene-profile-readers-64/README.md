# Typed profile readers, batch 64

Eight complete Pascal readers: **2,975 indexed / 3,035 owned bytes**, including
60 bytes outside the frozen index. The index denominator is unchanged.
See [API, ownership and native boundaries](../../recovered/pascal-scene-profile-readers/README.md).

`build.py` freshly compiles the actual production units with the pinned Delphi
compiler, resolves MAP symbols and source VMT extents, and proves full native
instruction/CFG/SEH/relocation equivalence using unchanged existing checkers.
The native bounds include independently checked managed cleanup continuations.
`verify.py` also checks disjoint ownership against every other installed layer,
accepted interval and index owner; replays all relocations; executes negative
controls and compiles/runs the source CPU fixture.

The fixture uses owned buffers, all eight camera child masks, nil/default/override
profiles, field offsets, untouched padding/outer guards, strings, vector counts,
changing live defaults, ordered reads, VMT name dispatch and setter arguments.
Retained services are explicit models, not recovered source credit.

`edit_demo.py` builds a complete byte-exact baseline EXE, changes the actual
seasonal Pascal guard `Values<>nil` to `Values=nil`, and builds another complete
EXE. Exactly `005DF41E` changes `84` to `85`. `mapped_fixture.py` loads each full
image into an owned Win32 allocation with HIGHLOW relocation and executes the
actual 231-byte reader: all 256 ANSI byte values, nil/default/override cases,
five ordered keys, managed assignment/cleanup, stack/FS, four nonvolatile
registers and guards. It models three retained entry boundaries, patches no
target instruction, and never invokes the PE entry point or installed game.
The other seven readers have exact full-image baseline bytes, strict proof and
source CPU tests, not a claim of mapped native end-to-end execution.

Use the configured pinned Python and current private sealed launcher/guard:

```
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/scene-profile-readers-64/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/scene-profile-readers-64/edit_demo.py
```

The launcher supplies the certified cache and resource limits locally; no host,
user, environment profile, absolute toolchain path or launcher belongs in Git.
Frozen reports are immutable; routine verification compares fresh results and
input hashes. Original checkers and historical reports are unchanged.

This is deliberately a smaller completed increment than the requested first
20–50k checkpoint. Codec/regex candidates did not establish a productive exact
compiler path. The profile pilot passed end-to-end, but measured family yield
remained low; further expansion was stopped. The camera preset helper was
refused for instruction/frame-registration order despite similar body length.
It has no installed body or credit. No random, accepted or stub functions were
added to reach a byte target. Next work should pilot the retained setters and
their cache effects before reserving a larger profile family.
