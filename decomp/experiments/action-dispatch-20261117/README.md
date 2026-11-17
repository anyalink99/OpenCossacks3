# Connected action-dispatch recovery batch

**Completed locally:** the [final measured result and implementation decision](../action-dispatch-results-20261118/README.md)
records the successful fresh proof, 164 tooling tests and byte-exact full EXE
checkpoint, including the failed trials and timing limitations.

This batch recovers and locally installs two official Delphi 7 `TBasicAction`
methods: Execute at `0x0042EDAC` and Update at `0x0042EDC8`, **52 unique source
bytes**. Native ownership was already established by the frozen index; both entries
were absent from local/remote acceptance and were claimed before production.
The [module guide](../../recovered/pascal-action-dispatch/README.md) describes the
API, ownership, installed scope, remaining original dependencies and pending stages.

Unlike the earlier rejected JPEG pair, this connected family dispatches borrowed
event pointers and needs no unproved direct-callee identity. Selection used that
evidence before compiling; it does not justify relaxing proof for other families.

The [proof](proof.json) retains both bodies, complete compiled/native CFGs,
relocation/replay evidence and the native/compiled class/event layout contract.
An 84-byte base instance and event fields at offsets 64/72 are independently checked
using native metadata and freshly compiled published-property RTTI. Execute's
dynamic-table entry and Update's VMT slot are verified directly in both images.
Callback receiver and Sender registers are checked explicitly. Original source
provenance, unique full intervals, other layers and accepted-ledger overlaps are
checked before installation. No stub, ASM or carrier helper is counted.

## Failures retained and acceptance validation

The measured run retains two preparation failures before successful production:

1. The new carrier used forward slashes in a Delphi `uses ... in` source path;
   the compiler could not find Classes.pas. A Windows-compatible relative path
   fixed source resolution without modifying the shared unit.
2. The layout test assumed the field-free descendant would have the base's
   84-byte size. Inspection of the saved DLL showed compiler padding to 88 bytes,
   while both actual base classes stayed 84 bytes and event offsets matched.
   The fixture assertion now checks the observed 88-byte test class separately.

Inspection also corrected the test's assumed Sender-register instruction to the
actual `mov edx,eax` sequence, before rerunning. Native code and Pascal bodies were
not rewritten. The first successful receipt is frozen in `proof.json`; earlier
compiler images/MAP/logs remain in the local measurement archive.

Final input review found that enumerating `sys.modules` misses historical helpers
loaded with `module_from_spec` without registration. The separate
[acceptance wrapper](validate.py) follows actual module/function references and
adds their hashes to [validation-inputs.json](validation-inputs.json). It preserves
all initial pins and performs a fresh strict proof, compares the frozen result,
checks installation and rechecks its input closure. Neither the frozen verifier
nor a historical checker was edited to conceal this gap.

The source layer and ledger are registered locally. Aggregate checkpoint and
measurement receipts are kept under `.local/action-dispatch-20261117/` and the
standard guarded validation receipt directory; only an actually successful
checkpoint establishes whole-file equality. No source-edit or runtime result is
claimed by this proof.

## Selected next optimization: reusable preparation for small library batches

Choose a **bounded batch-preparation helper**, building on the existing producer
and verification workflow. The two preparation failures here, plus the omitted
boundary-helper fallback in the earlier JPEG pilot, are concrete repeated costs.
Successful compilation itself takes a fraction of a second; new verifier/fixture
setup and validation consume much more elapsed work. This is evidence for a
targeted next increment, not proof of the project's largest bottleneck.

The helper should:

- Resolve declared source paths in the same layout used by the actual compiler,
  using an already tested carrier recipe and preserving source identities.
- Collect transitive helper identities from the actual loaded dependency graph,
  including dynamically loaded modules outside `sys.modules`; refuse missing pins.
- Produce one inspectable class/property/ABI inventory from the first real carrier
  so fixture padding and field offsets are observed before assertions are frozen.
- Retain that same fresh carrier for strict proof, under unchanged input checks,
  rather than adding a separate redundant compilation or accepting a draft.

Start with official Delphi library batches only. Do not add a global type graph,
cross-commit proof cache, scheduler or generalized decompiler in this increment.
The helper must not infer native ownership, callee identity or acceptance from a
name or shape. A real proof/ABI failure must remain a refusal.

Measure on fresh comparable connected batches: preparation time, setup-related
refusals, compiler invocations, total investigation-through-integration elapsed
time, accepted/installed unique bytes and unchanged correctness checks. Separate
full-checkpoint time and reused work. Keep failed trials. The desired outcome is
fewer avoidable setup cycles; neither a percentage speedup nor increased yield is
promised. This document selects the next implementation; it does not implement
that new helper.
