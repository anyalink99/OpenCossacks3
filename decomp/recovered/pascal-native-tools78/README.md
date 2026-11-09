# Default editor keys and live-manager readers78

This bounded increment installs three complete Pascal bodies, 2,666 unique
indexed bytes, in `recovered/project.json`. The rest of these subsystems remains
native. Carrier startup, VMTs, source boundary bodies and fixture models are
neither installed nor counted as recovered source.

| Entry | Source API | Indexed bytes |
|---|---|---:|
| `008A7EB0` | `PopulateDefaultMappings(Table)` | 1,734 |
| `00886BB4` | `TFireEffectView.ReadState(Reader)` | 200 |
| `0087A0D8` | `TFountainEffectView.ReadState(Reader)` | 732 |

The editor routine clears a retained native key-stroke collection and adds82
command/key/modifier triples. Its ordering corresponds to the historical
SynEdit default key table; see the [official release archive](https://sourceforge.net/projects/synedit/files/1%20-%20Stable%20Releases/SynEdit-2_0_6.zip/download).
Command/key values are words. Modifier bits0,1,2 mean Shift, Alt, Ctrl; other bits
are not assigned new meanings by this increment. Native collection clearing,
entry creation and lifetime remain `NativeClear`/`NativeAdd` boundaries.

The effect APIs read one ignored version integer after a retained base reader,
look up a named manager when the owner and registry exist, and reject a missing
entry, missing manager, unchanged manager or wrong manager kind. Kind2 selects
FireFX and kind5 selects FountainFX. The kind operation is a discriminator,
not an allocation factory. The descriptor has an observed pointer at offset16.
Fire then reads three booleans; Fountain reads the ordered fields and state
callback documented in `wire-schema.json`, then calls native completion.
The opaque Fountain field names retain their observed offsets rather than
inventing unproved property meanings.

All declared classes are **borrowed views**. Fire exposes24 bytes of a native48
byte object; Fountain exposes260 of296. Do not allocate, copy or free objects
through these types, including inherited `Create`/`Free` methods. The actual
objects and referenced managers must already have a valid native lifetime.
Reserved fields are not an editable object-ownership model. Native state setter
and completion semantics remain outside this increment.

`RegistryReference` links to native reference cell `008FBFA0`, whose stored
pointer addresses the actual live variable `008F4D4C`. Constructor `0076072C`
publishes Self through that reference at `00760790`. The live variable initially
contains nil. Source marker storage is never copied into the EXE. This proves
the indirection and publication role, not destruction/lifetime safety; a caller
must use an engine state with a valid registry reference.

The source-to-full-EXE example changes only the first default key, from26h to28h.
It changes one byte at `008A7EC2` and checks the changed command trace while
retaining the other81 key entries and both reader traces. Supported scalar
edits must preserve the existing instruction/address layout. Growing bodies,
new calls, changed ownership or changed address dependencies require new proof.

From the repository, under an active guarded claim:

```powershell
python decomp/experiments/native-tools-78/verify.py
python decomp/experiments/native-tools-78/edit_demo.py
python decomp/decomp.py mixed build --project recovered
```

The tests execute129 scenarios with real pinned Delphi stream encoding and
decoding on owned buffers. They check all82 triples, eight manager gate cases
for each of eight flag/value patterns and both readers, reserved bytes/guards,
nonvolatile registers, stack/FS restoration and unchanged selected entries.
Base reader, owner/registry/kind/setter/completion and table operations are
explicit retained-boundary models. Mapped tests run the three installed entries
from both complete EXEs with HIGHLOW relocation and RTL bridges. These tests do
not execute the PE entry, game, Steam, real native helper lifecycle, native game
exception unwinding or rendered frames.
