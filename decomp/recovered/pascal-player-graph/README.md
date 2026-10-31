# Recursive object payload loading, increment12

`C3ObjectGraph.TObjectPayload.Load(Stream): Boolean` replaces native `007C81A4`.
The complete body is5284 bytes:5267 indexed and17 independently bounded cleanup
bytes. The original index denominator is unchanged. This is one installed
subsystem increment; player loading and graph finalization are still unfinished.

The Boolean matters: nil stream returns true without touching Self. Each child
load overwrites the result. An unresolved fallback child sets false and breaks the
child loop, but final application continues. A child returned by the first factory
path does not trigger that fallback break. Exceptions propagate after managed
string cleanup. The legacy code ignores individual TStream.Read return counts;
this recovery does not introduce input validation or repair its error semantics.

## Source API and format

- Four initial strings, byte19, optional machine archive, reserved Int64 and the
  reference descriptor precede object data. The native reference table contains
  `TXGameObject`, `TXGroup`, `TXPlayer`, `i`, `u`, `g`, `p`. Descriptors enqueue a
  reference through the player's manager; the native final resolution pass remains
  `00790D10`. The object Reference/ReferenceAux fields are cleared before queuing.
- Vectors, scalar fields, animation/frame numbers, decal/state names, child-part
  archives and19 scalar parameters retain their original read and application
  order. The wire flag150 is read, then explicitly forced false.
- Extension version>=1 adds SkipChildren and its preparation hook; version>=2
  adds two flags and conditionally includes configured attachment archives;
  version>=4 reads ValueC4. Versions0..5 are covered by fixtures, without assuming
  these exhaust the real formats.
- Recursive child headers contain class/base/name strings. The existing factory
  is tried first; native definition lookup, virtual creation at+6C and initialization
  provide the fallback. Child state is loaded by this same recovered Pascal method.
- Temporary cache allocation/copy/free and direct/virtual setters preserve native
  ordering. Native child codecs, definition lookup, render/machine management,
  creation and setter implementations remain named native bindings.

Names for unknown scalar fields are deliberately offset-based. `TScalarPair`
contains two32-bit components at+148/+14C; `TVector3` is12 packed bytes. Borrowed
class prefixes expose exactly the offsets used by this increment, not complete
owning game types. Do not allocate, copy, finalize or free installed game objects
using these partial declarations. `TVectorView.Value` is at+1C. Native model
identity is at+1B8, parameter members at+18/+1C/+28/+38/+3C. Virtual object slots
+38, +6C and+A4 are spelled explicitly; unused slots are abstract.

`C3GraphNames.ReferenceTags` is a separate unit-global static table. Its compiler
import slot is identified by a six-byte address getter, the MAP data symbol,
relocations at both pointer sites and the slot's initial pointer. Only that slot
is bound to native `008FC4F0`. The getter/table storage earns no source credit and
is never installed. Treat the native strings as borrowed handles; no native table
allocation, resizing or finalization is authorized.

The caller owns Stream. Child objects belong to native factories/managers. The
only native free performed by Load is the original temporary cache free; exception
ownership remains as in the baseline. Fixture classes are separately allocated and
freed only by the owned test harness.

## Verification and supported editing

From the task worktree, with the local recovery configuration and active claim:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-12/verify.py
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/save-replay-12/edit_demo.py --storage C:/cossacks-deep/w
```

Initialize owned short storage with the existing guarded validation driver if this
is a new clone. The main `recovered/project.json` includes this layer. A fresh clean
validation compiles the full EXE and all registered verifiers. The accepted ledger
credits only this complete Load body, with unchanged strict `prove_body`, native
index ownership checks, MAP bounds and the complete reachable native/compiler CFG.
The local build archives retain DLL/MAP/code and compiler logs outside Git.

Supported demonstrated edit: change only `Flag150:=False` to `Flag150:=True` in an
owned source copy. `edit_demo.py` builds a complete5768048-byte EXE, verifies that
only the immediate at native `007C856A` changes, changes the fixture expectation
and reruns the Delphi fixture. Parameter/vector assignment, reference descriptors,
version gates and recursion are editable Pascal, but changing their ABI/layout
requires fresh proof and new behavior evidence rather than assuming safety.

`PlayerGraphChecks.dpr` makes GraphFixtureModels/StateFixtureModels explicit. They
are false by default; calling a retained facade outside fixture mode raises.
Owned fixtures exercise versions0..5, seven native descriptor names plus unknown,
queue callback arguments, layouts and scalar widths, recursive calls and unresolved
children, conditional state parameters, virtual notifications, cache/render dispatch,
every truncated wire prefix and caller stream lifetime. The strict fixture stream
raises on partial Read; this is an explicit test contract, not a claim that native
Read rejects partial input. Native factory/codec/render/state implementations are
opt-in synthetic models, never installed or counted. Active animation/state paths,
real child codec payloads and natural save/replay files are not behavior-tested.

Next coherent work: player Load `0078EF74`, its factory `0078EC3C`, then queued
reference lookup/finalization `0078E3F4`, `0078F90C`, `0078F998`, `0078FA24`,
`00790D10`. The remaining selected entries are listed in retained-native.json;
this increment releases those claims rather than reserving unstarted work.
