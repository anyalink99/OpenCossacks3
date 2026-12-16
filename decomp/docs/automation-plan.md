# Batch Recovery: Updated Goal

By owner directive on 2026-10-04, work has resumed. Goal: a buildable, modifiable
project of the entire game with gradual automatic replacement of ASM/opaque blocks by
verified high-level implementations. Technical names are acceptable. Restoring original
names and comments is not a build prerequisite.

The existing byte-exact mixed snapshot is a checkpoint, not proof of full Delphi
recovery. Do not overwrite it with experiments.

## Sequence and Criteria

1. **Reference baseline:** real launch of the mixed EXE with installed game data; menu
   and map. Replays are excluded from the current task by the owner. Control is via
   native injection only, without synthetic input or screenshots. Record the specific
   checks performed, not a single blanket flag.
2. **Address layer:** fresh compilation; verified bindings for calls, data, and
   internal jumps; exact comparison after operand relocation. Do not mask mismatches in
   arbitrary constants, registers, field offsets, or instructions. Start with the 164
   existing candidates (106 previously deferred in mixed Pascal).
3. **Library layer:** bulk probes of RTL/VCL/available libraries. Separate DCU-linked
   bodies from implementations freshly compiled from source. Do not treat a signature
   or name as proof of a body. Retain ambiguous matches.
4. **Batch runner:** stable IDs and input hashes, candidate queue, attempt log, resume
   after interruption, bounded retries, failure-reason buckets. First measurement is
   100–300 candidates, without promising a predetermined success rate. Use strict
   templates and dependency context for generation; do not treat arbitrary pseudocode
   as an implementation.
5. **Behavioral layer:** isolated comparisons of original and replacement — outputs,
   memory, exceptions/FPU — followed by identical game reference states. Passing tests
   do not prove equivalence over all inputs.
6. **Scaling:** fix systemic failure causes and rerun groups rather than running a
   manual loop per address. Separately track unknown code, embedded data, and container
   sections such as `.bind`.

## Acceptance Rules

- `literal_exact`: fresh bytes match across the full verified body range.
- `address_resolved_exact`: bytes match after verified relocation of address fields;
  all bindings and edits are enumerated. This does not prove recovery of called
  functions' implementations: they may remain native.
- `behavior_tested`: separate status with the list of tests and coverage limits.
- `candidate`/`blocked`: never installed automatically in place of working code.
- Any failed attempt leaves the original ASM and baseline working.
- New relocations, grown bodies, and unknown tables require separate verification, not
  blanket permission to patch the PE.

ASM byte percentage, accepted candidate ratio, Pascal coverage, and runtime checks are
published separately. No combined "total progress" percentage is computed from them.
