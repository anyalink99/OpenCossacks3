# Serializer and persistent-list increment76

This mixed sequential increment installs26 complete Pascal methods,3,842 unique
indexed and owned bytes. It adds serializer APIs and list owner-reference fixups
to `recovered/project.json`. It does not complete any of the corresponding
engine subsystems. Types are borrowed native views, not owning replacements.

| Unit | Supported native operations | New bodies / indexed bytes |
| --- | --- | --- |
| `Serializers76` | Base list archive reader, version0, count/item-size/capacity and raw payload | 1 /94 |
| `Effects76` | Base behaviour and enabled post-effect state read/write | 4 /118 |
| `Animated76` | Version5 animated sprite writer, section/child records and parameter fields | 1 /1,775 |
| `FaceGroups76` | Export vertex, texture and normal index lists through native AddToList | 1 /83 |
| `ListReaders76` | Persistent-list callback dispatch; frame/bone/face owner fixups; bone/root version suffixes | 6 /208 |
| `FaceFilers76` | Face material/group versions0/1; indexed-face list and mode extension | 4 /328 |
| `BehaviourFilers76` | Movement path read/write; condition writer; progress-state reader | 4 /652 |
| `FallFilers76` | Scalar physical-state read/write, preserving the original field widths and ordering | 2 /362 |
| `TailFilers76` | Decal-child names/raw12-byte records; particle effect scale read/write | 3 /222 |

Every public selected method is named in `api.json`; `targets.json` records its
native VA and all retained call identities. Prefix extents and known native VMT
class identities are checked in `layouts.json`. Offset-based names intentionally
retain uncertainty about gameplay semantics. `TFallView` is an observed76-byte
prefix; this increment does not assert an independent native class-name identity.
Native collection/callback dispatch uses explicit Delphi7 virtual slot layouts.
`TListReadView.AfterRead` is a method event with an actual Sender argument.

Callers must supply live non-nil objects and child storage with native invariants.
No nil recovery or validation has been added. The native owner retains lifetime
and allocation, including path creation/clearing, list loader factories, referenced
animation/color/curve objects and registry results. Do not construct, clone,
copy, zero, resize or destroy engine objects using these partial classes. Managed
AnsiString fields belong to the live native object and Delphi runtime. Raw owned
buffers in tests are fixtures only; they are not constructors for engine objects.
No source VMT, source class allocation or global replacement is installed.

New methods call other selected methods where the native code does. Retained
helper facades raise when executed without a bridge; they are never installed
or credited as source. Boundaries include list loading/serialization, capacity,
child accessors/factories, inherited state handling, enabled-state setter,
name lookup and registration, path lifecycle, nested colors/curves and face-list
expansion. These functions retain their native bodies in the mixed EXE. Two
genuinely empty persistent base filer methods are freshly proved as exact
one-byte RET dependencies, earn zero credit and are not patched or installed.

The owned executable tests use real pinned RTL streams for wire encoding and
decoding, with31 explicit object/accessor/error/factory/registry boundary models.
Virtual reader/writer adapters, capacity and child-list virtual methods also use
explicit owned models. These models test call order, argument identity, selected
field updates and serialized values; they do not establish the implementation
of the retained helper or actual game-owned allocation. The selected26 bodies
are never patched over in either mapped image.

Fresh source tests pass114 scenarios /273,408 assertions and119 corrupt-input
controls. They cover empty/one/two-item collections; strings containing NUL;
nil/non-nil optional writer references; material versions0/1 and rejected77;
bone/indexed-face version errors; callback Sender/self; frame/bone/face owner
fixups; movement default/explicit state and path counts; condition fields;
progress owner absent/present, lookup nil/present, primary/secondary setter;
physical Single/integer/Boolean ordering; decal names/raw payload; particle
Single-to-Extended wire encoding. Normal calls check stack, FS and four preserved
registers through an ASM wrapper, except the four-argument face-export call,
which uses a typed procedural call and explicit argument/guard assertions.

Error77 cases use the fixture's error-boundary exception. Source managed-string
finally cleanup executes, but native game exception identity, arbitrary malformed
streams, allocation failures and exception unwinding through real native factories
are not established. Nor are owning lifecycle, actual helper semantics, natural
simulation/render frames, PE entry or installed game/Steam/mod/profile behavior.

Supported edit example: in `Serializers76.pas`, change `Count>0` to `Count>=0`
in the raw-read condition, in an owned build copy. `edit_demo.py` requires the
baseline whole EXE to match the pinned original SHA, rebuilds from changed Pascal,
and requires exactly one changed byte at `004A9591`. Empty records then issue one
zero-byte raw read; positive record payloads and other serializers retain their
expectations. Both full images execute all26 selected methods /114 scenarios.
The sample edit demonstrates editability, not a change applied to baseline.

Run with the current local sealed launcher, live source claim and certified cache:

```
python decomp/experiments/sequential-recovery-76/verify.py
python decomp/experiments/sequential-recovery-76/edit_demo.py --cache <certified-local-cache>
```

The first recompiles complete Pascal/MAP/CFG/SEH/HIGHLOW proofs, source CPU and
negatives. The second builds both full EXEs and runs the mapped fixture. Launchers,
environment profiles, output binaries, logs and timers remain ignored and local.
Guarded validation of the exact clean committed HEAD is required afterwards.

Thirteen other reserved serializers remain deferred, with per-VA reasons in
`deferred.json`: native globals/RTTI, owning nested factories, unknown child
layouts and a two-finally-frame list writer. These are future recovery work,
not rejected bytes and not accepted source. The earlier1518-byte OSW slot22
candidate is also deferred: its old BuildList method-name hypothesis was wrong;
the83-byte neighboring exporter is proved independently.
