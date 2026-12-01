# Binding rule v1: interface thunk jumps bound by MAP symbol (rule module, optional)

Separate, versioned rule module proposed by DATA7 (wave 7) for question (2) of
[compiled-typeinfo-tails-20261130](../compiled-typeinfo-tails-20261130/README.md): the rel32 operand of an interface
adjustor thunk (`add eax,imm; jmp method`) whose target is a method installed by **another** layer (System/Classes
`_AddRef`/`_Release`/`QueryInterface`, VCL help viewers, SynEdit plugin methods, ...). The accepted family owns the
head and padding bytes of those thunks but refuses the operand (`unbound branch target`). It is **not part of the
main family** ([class-metadata-witness-3-20261130](../class-metadata-witness-3-20261130/README.md)).

## Rule ([binding.py](binding.py))

For each refused `thunk_N_target` of a record paired by the accepted rule in layer L:

1. T = the compiled jump target (fresh compile of L);
2. s = the detailed-MAP public at exactly T in that compile; it must be the only public at T and occur at no other
   address of the MAP (no overloads, no duplicates);
3. F = the unique installed `recovered_pascal` function of the manifest view whose native entry `va` is the native
   thunk's jump target and whose link_proof has a `compiled_va` C (installing layer L2);
4. the fresh compile of L2 must carry the same unique public s at exactly C.

The operand is then encoded as in the accepted family (`branch` model: F's native entry minus the end of the operand),
with the placement key `addr@<va>` and provenance `['symbol', L2, F, s]`.

**Soundness.** Step 3 uses the native jump target only to *propose* one installed function; the binding holds only
when two independent fresh compiles agree that the thunk's target in L and the installed body F in L2 are the same
Pascal routine: a routine name that is unique in both MAPs names one routine of the program, F is proven byte-exact
at its native address by its own layer, and the class itself is paired by the accepted rule (same name, same thunk
layout). A wrong proposal yields another symbol in L2 and is refused; a target without a unique MAP public
(anonymous or overloaded code) is refused. The verifier repeats every compile (L and each L2) afresh, with no cache.

Open point for the owner: step 3 reads the native operand to choose the candidate. An alternative without that read
would index every installed function by its MAP symbol, which needs a compile of every installed layer.

## Code and tests

discover.py, verify.py and physical.py are versioned copies of the accepted family's files (plan.py and
describe.py imported from `compiled-typeinfo-tails-20261130/`, pinned). `binding.install` keeps each compile's
detailed MAP (same `recovery_carriers.compile_workspace` call), records the current `Placements` and the installed
layers, and replaces `describe.model` by a model that returns only the bound `thunk_N_target` rows. Targets are
the VMTs with an unowned thunk operand (so the accepted layer choice of `discover.build` pairs exactly those). discover.py must
run without `--cache` (the MAPs are needed). [tests.py](tests.py): MAP parsing keeps only unique publics; a matching
symbol is bound with the expected `branch` model and provenance; another symbol, zero or two installed functions
at the native target, and a target without a MAP public are refused.

Result on the scratch proof: see [INTEGRATION.md](INTEGRATION.md).
