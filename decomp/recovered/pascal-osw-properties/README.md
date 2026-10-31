# OSW typed node properties

This increment installs 38 complete Pascal bodies: 5,073 unique indexed bytes plus
217 independently bounded exception-cleanup/continuation bytes, 5,290 full native
bytes within the user ceiling of10,000. Only targets in save-replay-09 are installed;
conversion/storage facades, borrowed views and fixture models earn zero credit.
It extends the save/replay configuration layer; it does not finish the formats.

## API and supported edits

`C3OSWProperties.TNode` exposes Boolean/Byte/Word/Integer/Single/Double reads with
fallbacks; Boolean/Integer/Single/Double writes; AnsiString and WideString reads and
writes; direct numeric getters/setters; four-component vector/color serialization,
three-component vector reads/writes, two-component vector reads, line-list and
multiline access, four default-omission writers, and Detach. HexDigit is a separately
proved 40-byte helper. The exact installed entries are in the experiment targets.

* Scalar property names equal to **#0** (one NUL character) use Self. Empty string
  is a different name and invokes native lookup. A missing node or codec failure
  returns the supplied default. An unsuccessful Ensure leaves scalar writers inert.
* Vector records are16/12/8 bytes; Color4 is four Singles. X/Y/Z/W and
  Red/Green/Blue/Alpha keys preserve native order. Components above the dimension
  are ignored. Missing sections preserve the whole default; absent components in
  an existing section use zero while unrequested slots retain their defaults.
  The vector2/vector3 readers deliberately preserve the native preliminary lookup
  and the second lookup whose result is used; callbacks must tolerate both calls.
  SerializeVector4/Color4 consult Document.Writing, use the native single-property
  serializer, and return false when a read cannot find its section.
* SetWideValue emits four uppercase hexadecimal digits per UTF-16 code unit,
  including NUL and surrogate code units. Native HexWord formatting and WideValue
  decoding remain boundaries; no replacement byte encoding is introduced.
* ReadLines rejects nil destinations and empty keys, looks up the section (including
  #0), clears a valid destination even when the section is missing, and optionally
  strips exactly one leading semicolon per line. WriteLines rejects nil/empty key,
  replaces children and optionally adds one semicolon. Its #0 key uses Self.
  Asterisk child creation/repeated-key semantics belong to native Ensure/storage.
  ReadMultiline/WriteMultiline use the engine-owned shared TStrings buffer;
  these operations are neither independently reentrant nor independently allocated.
* WriteDefaultInteger/String/Single/Boolean stores unequal values or always stores
  #0 on Self. Equal named defaults destroy an existing native child through its
  virtual destructor. This requires actual native-owned children and their native
  unregistering destructor, not arbitrary borrowed pointers. No schema migration
  or unknown-section skipping is added.
* Detach invokes Parent.RemoveChild, otherwise Document.Remove, then clears both
  borrowed references. It neither frees the node nor frees its old owner.

Supported edits include default-omission policy, scalar defaults and multiline
prefix policy while preserving the existing ABI, widths and ownership. The
reproducible edit demo changes integer omission from unequal-to-default to
above-default while keeping #0 writes. Exactly one conditional-branch byte changes
in the complete EXE. Layout, framing and codec changes require separate evidence.

## Native boundaries and ownership

TNode describes only the borrowed native prefix: Parent+4, Document+8,
Children+12, Text+16 and Key+20. TDocumentView describes Writing+9, not an owning
allocation contract. Do not create, copy, resize or free these views as game
objects. Existing native factories/storage/destructors own the real objects.
AnsiString/WideString parameters and hidden results preserve D7 managed ownership;
caller-provided TStrings objects remain caller-owned. Detach transfers no allocation.

Find/Ensure/Count/At/ClearChildren/RemoveChild/document removal, codec class methods,
wide decoding, real parsing and single-property serialization remain bound to exact
native addresses. The seven native codec VMT headers have independently checked
self-pointers and4-byte instance identity; they do not authorize game allocation.
The multiline global is a pinned PE zero-filled slot, initialized by the engine.
No facade implementation, synthetic tree or fixture initializer is installed.

All complete bodies retain strict native index/independent bounds, fresh compiler
MAP, complete CFG and immutable address-link proof. Scalar-return finally frames
also require exact registration, relocation, FS ownership, cleanup backjump and
return grammars. Negative checks cover malformed frames, runtime identity, FS and
return instructions in addition to truncated/changed bodies and the byte ceiling.
Stock RTL ABI spans are verified separately and earn zero source coverage.

## Reproduction and limits

After sync/claim, run expensive commands through `tools/recovery.py run --claim ID --`:

```
python decomp/experiments/save-replay-09/verify.py
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/save-replay-09/edit_demo.py --storage C:/cossacks-deep/w
```

The storage directory must first be marked by the existing guarded short-validation
driver. The edit demonstration uses a fresh owned source copy; it never edits an
installed game, profile or mod. The unchanged full build is byte-identical to the
pinned executable. The changed build permits only the single expected branch byte.

OSWChecks uses explicitly enabled conversion/storage models and a synthetic owned
Delphi node subclass. It checks2,056 assertions: scalar widths/fallbacks and embedded
NUL names, all256 hex inputs, vector/color slots, UTF-16 emission, line-prefix rules,
optional-property destruction and detachment. The models are isolated boundaries,
not proof of native codec or child-storage equivalence. The edited fixture changes
its policy expectation and passes again. No natural save/replay session, installed
game object, actual text/binary document parser, or rendered result is tested.
Unmatched candidates are listed separately and have no source credit. Remaining
work includes document lookup/text framing, integer lists, managed named sets,
wide decoder reconstruction and unmatched vector/key helpers.
