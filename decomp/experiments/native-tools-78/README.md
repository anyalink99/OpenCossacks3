# Native tools78 proof

Three complete Pascal bodies add2,666 indexed=owned bytes, with zero outside-index
credit. `build.py` uses the pinned compiler and unchanged ordinary/managed bounds
and `prove_body`. MAP ownership, complete CFG/finally envelopes and every linked
operand are retained. No old checker, runtime backend or frozen proof is edited.
The source layer is `pascal-native-tools78`, module `native-tools-78`.

`verify.py` checks foreign indexed owners, installed and accepted overlaps,
relocation replay, real borrowed/native extents, registry alias publication,
native field read/write widths and the native82-pair instruction trace.
Negative controls cover truncated/opcode bodies, MAP limits, wrong callee
identity, damaged finally handlers, registry reference/initial state/publication,
borrowed extents, foreign ownership and disabled assertions. The source carrier
retains VMTs only to verify extents; none are installed.

`fixture.py` uses real D7 streams and explicitly modeled retained boundaries,
not replacement bodies for selected source entries. It checks129 normal-path
scenarios,255,641 source assertions, guards, full expected buffer bytes and
register/stack/FS preservation. The full-EXE edit replay checks129 scenarios /
255,799 assertions per image, including the expected changed key. Assertions
include owned PE loading and relocation checks; their number is not a coverage
metric or a claim of natural engine testing.

`edit_demo.py` builds a byte-exact full baseline, changes an actual Pascal key
literal, builds an edited full EXE and executes the three installed entries from
both owned images. Exactly one byte changes at `008A7EC2`; selected entry points
are never patched to models. No game startup, Steam, DLL-export loader, installed
assets/profile, native helper ownership/lifetime or native exception unwinding
is exercised. Unsupported Steam loader prototypes remain ignored local research
and do not appear in this source increment.

See the [API, borrowing rules and edit scope](../../recovered/pascal-native-tools78/README.md).
