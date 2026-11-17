# LEGIE recovery toolchain assessment

Assessment date: 17 November 2026. Examined `legie_decomp` revision
`b6131fe678fac32a0f58210763eefe79282fde9f` against Cossacks `e6f32e93`
(production tooling from `81f0c940`). Paths prefixed with `tools/`, `src/`,
`analysis/` or `glscene/` below refer to that LEGIE snapshot unless linked otherwise.

The project provides useful GLScene reference material and compact analysis views.
Its normalized instruction matcher is not a replacement for the complete-body,
identity, relocation, ownership and replay proofs required by Cossacks. No speedup
was measured. Inspection and small synthetic Python probes did not compile or
execute the game, install packages, or change Cossacks executable inputs.

See the [toolchain roadmap](RECOVERY_TOOLCHAIN_ROADMAP.md) and
[Space Rangers assessment](RECOVERY_TOOLCHAIN_RESEARCH.md) for the broader plan.

## Useful reference material

The project's README identifies Delphi 7, GLScene 1.0.0.0714 and FMOD 3.75.
The GLScene source tree contains 225 Pascal files. Comparing their basenames with
Cossacks `decomp/recovered` found 40 represented there, of which seven upstream
files had at least one local copy equal after CRLF-to-LF normalization:

- `Base/PerlinNoise.pas`
- `Base/VectorTypes.pas`
- `GLBaseMeshSilhouette.pas`
- `GLCadencer.pas`
- `GLFireFX.pas`
- `GLMesh.pas`
- `GLSpaceText.pas`

`Base/VectorGeometry.pas` differs from
`decomp/recovered/pascal-glscene-math/2006/VectorGeometry.pas` in one line only:
the local unit declaration adds the already documented carrier assertion directive.
This confirms useful overlap with an existing source family. It does not establish
that the whole game uses this exact GLScene revision.

The 185 other basenames are absent from the searched recovered tree; this is not
evidence that they are absent from every reference archive, linked into Cossacks,
or still need recovery. The tree includes design-time and optional modules.
Candidate reference areas include `Base/SpatialPartitioning.pas`,
`Base/HeightTileFile.pas`, `Base/CurvesAndSurfaces.pas`, and file-format units.
Check existing archives and native usage before selecting any new work.

Recommended use: inventory versioned library units and search native names,
layouts, constants and call relationships before reconstructing an algorithm.
Compile a selected source only under an established ownership claim and prove it
against Cossacks. Library presence and equal filenames grant no source credit.

## Analysis views worth adopting

`tools/asm_analyzer.py` and its generated JSON expose several convenient queries:

| View | Cossacks application | Required qualification |
| --- | --- | --- |
| String literal to referring functions | Find script diagnostics, file loaders, configuration and UI paths by recognizable text. | Store binary identity, encoding, instruction site and ownership evidence; text proximity alone is insufficient. |
| Global to readers and writers | Find initialization, mutation and lifetime dependencies around shared state. | Decode memory access semantics; distinguish reads, writes and read-modify-write operations, including aliases and unknown indirect accesses. |
| Call graph with names and addresses | Assemble a connected recovery family and find accepted source callees. | Use stable address/owner identities, not short names that can collide. Preserve unresolved indirect calls. |
| State-variable writer list | Locate candidate changes to a subsystem's state. | A writer list is not a transition graph or runtime trace; recover values and controlling predicates separately. |
| Name or original-address diff query | Inspect an existing compilation without rebuilding it. | Use the retained Pascal/MAP/CFG artifacts and strict identity bindings from our proof route. |

The upstream reader/writer classification recognizes selected `mov` destinations
through text patterns. It is a discovery heuristic rather than a complete memory
effects analysis. `trace_game_state` simply returns functions recorded as writers
of one hardcoded global. Adopt the query design with decoded Cossacks evidence,
not the target-specific addresses or regex classifications as proof.

These views extend roadmap items 9 and 10. A practical first output is a candidate
report that answers: which strings identify this code, which state it reads or
changes, who else uses that state, and which dependencies already have accepted
implementations.

## Table recovery and string generation

`tools/extract_full_strings.py` follows a known 728-entry case jump table, identifies
string-assignment handlers, reads Delphi AnsiString lengths and emits Pascal with
an explicit encoding. This suggests a useful investigation pattern for named
tables and dispatch data in Cossacks: recover structure and references together.

Its implementation is not a ready-made strict extractor. Handler classification
uses short byte patterns without establishing the called RTL identity; unknown,
default and unreadable cases are ultimately emitted as empty strings. A default
that leaves a result unchanged is not equivalent to clearing it. The older
`build_text_table.py` also truncates long strings. Neither behavior should be used
to generate accepted Cossacks data.

A Cossacks implementation would preserve unresolved entries, validate the full
table extent and every handler, retain exact encoding and string contents, and
test long strings, quotes, empty assignments and unchanged-result cases. Source
emission must preserve escaped quotes across chunk boundaries. Generated source
still requires the normal ownership and installation proof; extracting binary
contents alone does not meet the independence criterion.

## Verified limitations of the matcher

`tools/asm_differ.py` compares normalized instruction text. In `unify_operands`,
different global names can collapse to the same placeholder, and five-to-eight
digit hexadecimal operands can collapse to a generic immediate. There is no
independent identity proof for those substitutions.

The following probes executed only the inspected function definitions extracted
through Python AST, using synthetic inputs and the configured analysis runtime.
They did not invoke the upstream module's CLI or build scripts.

| Synthetic input pair | Actual upstream result |
| --- | --- |
| `mov eax,0x123456` versus `mov eax,0x654321` | `match` |
| `mov eax,[<GVAR:first>]` versus `mov eax,[<GVAR:second>]` | `match` |

The disassembler also stops at the first `ret` or `int3`. A synthetic CODE section
at `00401000`, with bytes `85 c0 74 01 c3 90 c3`, contains:

```text
00401000  test eax,eax
00401002  je   00401005
00401004  ret
00401005  nop
00401006  ret
```

`disassemble_function`, supplied the complete seven-byte range, returned only the
first three instructions. The reachable branch target and second return were
omitted. This is a concrete reason to keep our independent MAP bounds and complete
reachable CFG analysis. `progress.py` labels a 100% normalized instruction result
as MATCH, so that label is not an exact-byte or complete-body certificate.

The checked-in `analysis/progress_report.txt`, dated 2 March 2026, reports zero
MATCH results among 131 functions in its report. This historical artifact is not
a fresh measurement of the examined source. The source contains explicit stubs,
including cutscene routines and an unresolved sound stream helper; a compilable
project therefore does not establish completed recovery or verified gameplay.

## Build and reuse boundaries

`tools/build.py` assumes a fixed Delphi installation path and can terminate every
process named `Legie.exe` when replacing a locked output. It does not provide our
owned-process runtime boundary. Do not run that workflow as a Cossacks harness.
The bundled archive extractor also needs destination containment and input-range
validation before any reuse. LEGIE archive formats and assets have no established
application to Cossacks.

The repository has a root MIT license, while `glscene/Source/readme.htm` identifies
GLScene's Mozilla Public License. Preserve and review component-specific notices;
the root license is not evidence that all third-party libraries, game assets or
compiler material have the same terms. No implementation or asset was imported.

The [implementation plan](RECOVERY_TOOLCHAIN_IMPLEMENTATION_PLAN.md) places the
reference search and xref views in the first evidence increment, and uses the
matcher counterexamples in diagnostic validation. Table generation remains a
separate source-data increment after storage and handler identities are proved.

## Evidence identities and next actions

SHA256 of inspected files, using their cloned bytes:

| Upstream path | SHA256 |
| --- | --- |
| `tools/asm_differ.py` | `a2b1292aa3fc9a58e8a66e15f817ed1035ec6e0ff088f239c54515ff750c807e` |
| `tools/asm_analyzer.py` | `5f1ae45d17b62660e328fe8751dc606a4112483532d728c04c5d1ac2208d0f17` |
| `tools/extract_full_strings.py` | `8543b5f41d01cc448751e0f2f338a313bd89df0aa72413d55f3999a95b7a2f27` |
| `glscene/Source/Base/VectorGeometry.pas` | `1af7ed69714b33d1f2da820095ed35fb642bce5f2a907b255ac497d604e8c98a` |

1. Extend the planned candidate query with string references and decoded global
   readers/writers, preserving unresolved effects and ownership.
2. Add the GLScene snapshot to reference-source discovery, checking existing
   archives and native linkage before selecting a family.
3. Use a bounded source-table recovery experiment when a selected Cossacks module
   needs one, with explicit default and encoding semantics.
4. Include changed-constant, changed-global and early-return examples in validation
   of any new diagnostic adapter, so visual similarity cannot be presented as proof.

The strongest additions are state-centric discovery and library reference search.
The existing strict matcher, proof cache, worker isolation and acceptance ledger
remain the foundation of Cossacks recovery.
