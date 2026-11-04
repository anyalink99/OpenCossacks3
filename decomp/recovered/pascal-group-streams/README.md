# Group streams

`C3GroupStreams.TGroup.Load(Stream, Legacy)` and `Save(Stream, Legacy)` are
installed at `007B0598` and `007B0E38`. Their complete native bodies occupy
2,201 and 1,951 bytes: 4,124 indexed bytes plus 28 finally/epilogue bytes.
Only these two methods are installed and counted. The compile-only
`GroupProbe.dll` must never be loaded.

The API reads versions 0–7 and writes version 7. `Legacy > 0` identifies members
by integer object ID; zero uses full names. The reader restores the machine's
owner, members and three member references, fixed 16-byte records, values,
relative clock time, movement flags and a delayed owner callback. Invalid IDs
and objects failing the original `TXGameObject` class test are skipped.
Records remain opaque bytes; the meaning of unnamed scalar fields is not claimed.

`TGroup` has the complete 432-byte field extent and the three managed string
offsets `$0C/$E0/$158`. Native construction, destruction and service methods are
retained. Child classes, the 376-byte `TMember` prefix and the clock prefix are
borrowed views. The real `TXGameObject` is 440 bytes with additional managed
fields. Never allocate, copy or free an engine object using these borrowed
source types. CPU fixture subclasses are separate, owned stand-ins.

The `is TMember` instruction binds the original class reference at `007C3160`;
source VMTs are not installed. The clock import at `008FC414` points to a mutable
pointer cell, not directly to a heap clock. No source global initializer is
installed. Strings and stream lifetime follow the caller's original ownership.

The original writer emits one uninitialized reserved local byte; the loader
reads and discards it. There is no deterministic whole-file golden claim for
that byte. Another, explicitly initialized Boolean disables formation writing
in the baseline, while the loader supports the optional two-child chunk.
The original use of `TStream.Read/Write` does not add short-transfer validation
or hostile-file bounds. These behaviors are preserved, not silently repaired.

The fixture service hook is disabled by default and raises on use without an
explicit owned model. Its 27 facades bind original native methods in the EXE;
they are not substitutes installed into the engine. Formation/movement and
other remaining native serializers, the virtual group state, engine factories
and post-load services remain native boundaries.

Reproduce from the repository root, using the active shared claim:

```powershell
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-39/verify.py
python tools/recovery.py run --claim <claim> -- python decomp/experiments/save-replay-39/edit_demo.py
```

The verifier recompiles real production sources, checks complete MAP/CFG,
relocations, stock runtime spans, native layouts/class slots and 16 negative
mutations, then executes 385 owned CPU assertions. Versions 0–7, both reference
modes, missing/wrong-class IDs, record/value order, callback and clock rebasing,
nil streams and propagated partial I/O exceptions are covered.

The editing demonstration changes the actual writer's formation Boolean from
False to True in an owned temporary copy. It builds complete baseline/edited
EXEs, requires exactly one changed immediate byte, and runs 409 CPU assertions
that observe both formation callbacks and read their marker chunks. This is a
supported layout-preserving source edit, not execution of the native child
formats. No game process, installed assets, profile or mods are touched.
Natural saves/replays/maps, native object lifetime and a representative real-file
corpus still require separate validation. The whole topic remains incomplete.
