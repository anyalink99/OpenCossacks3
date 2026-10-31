# OSW value and binary document header kernels

This increment installs5 complete Pascal bodies:877 indexed bytes plus18 independent
cleanup/continuation bytes,895 full native bytes. Combined with document increment10,
the authorized batch accepts15 of18 candidates:4,577 indexed +160 outside-index =
4,737 full bytes within the10,000-byte ceiling. FullKey, named-set writing and dotted/
indexed document lookup remain native because their complete instruction proof was
not obtained. Their ignored local analysis is preserved; no draft earns credit.

## API, types and native behavior

* `NumericSection(const Value)` rejects empty names and accepts all-digit ASCII
  names. Any name whose first byte is an asterisk is accepted without inspecting
  the suffix. Signs, spaces and decimal points are rejected. This exact70-byte
  predicate is also the native target used by the earlier document key formatters.
* `TNode.DecodeWide` decodes four hexadecimal digits per UTF-16 code unit,
  preserving NUL, surrogate and other code units. Incomplete trailing groups are
  ignored; input shorter than four bytes yields empty output. If a complete group
  has any invalid digit, the entire original AnsiString is converted to WideString,
  replacing any already decoded prefix. It does not apply a caller default.
  HexDigit is separately proved in the earlier property module. Wide allocation
  uses an explicit native ResizeWide facade: the original helper differs from the
  pinned stock DCU implementation, so no false stock identity is claimed. Its
  fixture-only model uses ordinary Delphi SetLength and earns zero source credit.
* `TNode.ReadVector4(Name,Default,Components)` borrows a nonnil pointer to a complete
  16-byte TVector4 default and returns a complete16-byte value. #0 selects Self;
  empty name still invokes native lookup. It preserves the preliminary discarded
  lookup, copies the default, then uses a second lookup. Requested X/Y/Z/W properties
  use the native Single getter with zero fallback. Missing sections preserve the
  whole default; unrequested slots preserve their default values.
* `TNode.SerializeVector3(Value,Name,Components)` borrows a writable pointer to
  three Singles. It uses the document mode to select native Find/Ensure and calls
  the native single-property serializer for X/Y/Z. A missing read returns false;
  an available node returns true even when no components are requested. The value
  pointer is only dereferenced for requested components on an available node.
* `SaveBinary(Document,Stream)` writes the four magic bytes14/15/16/17 hex, a
  32-bit native root count, and delegates each root to its existing binary writer.
  The loop reads Count again after the header write; it does not invent a stable
  snapshot across virtual stream callbacks. The stream is caller-owned and is not
  freed on success or exceptions. Document, its roots and stream must be initialized
  and nonnil. The legacy result is deliberately unassigned: native code returns
  incoming EBX bits. Call as a statement and ignore the Boolean result; it is not
  an error/success indicator. Adding an invented success result would break proof.

`TComponentCount` is a four-byte register/stack carrier whose low byte selects the
number of components; high bytes are ignored. Absolute aliases C, S and R expose
that byte and the existing managed-name/result homes required by native ABI.
They are aliases, not extra storage or owners; do not finalize them independently.
These declarations make the real compiler reproduce the complete native frame.
They do not bypass or modify the instruction/CFG checker and earn no separate credit.
`TDocumentHandle` and `TStreamHandle` are each one borrowed four-byte pointer carried
by value; they do not own or allocate the referenced object.

## Ownership and usable edits

TNode describes only Parent+4, Document+8, Children+12, Text+16 and Key+20. Document
roots are+4, encoding+8 and mode+9; the non-owning collection record has Count+12.
These are borrowed native prefixes, not allocation/copy/resize/free contracts for
engine objects. Do not New/Dispose a collection view or Create a node/document view
as a game allocation. Native factories and owners retain their complete objects.
The earlier property view and this typed view are distinct Pascal types with the
same evidenced prefix; explicit casts are borrowed accesses, not owning copies.

Find/Ensure, Single property IO, root Count/Item, child binary payloads and wide
allocation remain explicit native boundaries. Fixture models are disabled unless
C3OSWProperties.FixtureMode is explicitly enabled. No facade/model implementation,
synthetic class or compiler VMT is installed or counted as recovered source.

The verified supported edit is numeric marker policy: the reproducible
demonstration changes the leading marker from asterisk to hash. Decoder fallback,
vector defaults and iteration are source-level extension points that require
fresh bounds/link/behavior checks for each change. BinaryMagic binds the existing
native data slot; editing its typed source constant alone does not install a
changed data value. Preserve the native ABI and managed ownership. Exactly one comparison immediate changes in the full
EXE, and updated owned fixture expectations pass. This changes key classification
for production document formatters too; it is not a format migration or reader
compatibility guarantee. Wire widths, ownership and child payload changes need
new independent evidence. The full save/replay subsystem remains incomplete.

## Reproduce and validation limits

After sync/shared claim, run expensive commands through recovery.py run --claim ID --:

```
python decomp/experiments/save-replay-11/verify.py
python decomp/decomp.py mixed build --project recovered
python decomp/experiments/save-replay-11/edit_demo.py --storage C:/cossacks-deep/w
```

The short storage must first be marked by the existing guarded validation driver.
The untouched build is a complete byte-exact EXE. The source-edit run uses a fresh
owned source copy, permits just the one expected comparison byte, and changes no
installed game, mod or profile. Full native and compiler MAP/CFG bounds, strict
instruction/address proof and a combined10,000-byte cap are reproducible. Stock
ABI matches earn no source credit; the modified native allocator is pinned as a
facade rather than falsely asserted equal to its fixture RTL implementation.

ValuesChecks runs72,975 assertions on owned synthetic nodes/collections and memory
streams: all65,536 UTF-16 units, invalid/truncated hex and ANSI fallback, all one-byte
numeric names, 512 component-count values/default cases, vector read/write modes,
physical prefix/carrier widths, binary header and modeled child order, count reread
after a stream callback, and exception/caller-stream ownership. Lookup/property
conversion, collection access, allocation and child binary callbacks are explicit
models. They do not establish native backend equivalence, natural game save/replay
roundtrips, native full child payloads, installed engine object ownership or rendered
output. The undefined binary return is ignored in every fixture.
