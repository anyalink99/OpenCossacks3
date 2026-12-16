# Historical GLScene and DWS II: Survey of October 16, 2026

Time-boxed ten-minute survey. New recovered coverage: **0 bytes**.
Additional candidates were identified; production manifest and accepted ledger were untouched.

Original sources of three geometry variants and `GeometryBB` were compiled with
pinned Delphi 7, then scanned with existing `literal_hits` (full body, closed CFG,
no address references or relocations). No probe DLLs were executed. All ambiguous
addresses are retained. Machine-body equality does not prove provenance, ABI,
original name, or module ownership.

| Geometry | MAP symbols | Matched symbols | Single address | Unique candidate bytes | Bytes outside accepted ledger |
| --- | ---: | ---: | ---: | ---: | ---: |
| GLScene 0.9.1, 2003 archive | 351 | 113 | 61 | 4 430 | 2 828 |
| GLScene 1.0.0.0714, 2006 archive | 374 | 108 | 59 | 3 794 | 2 188 |
| Previously surveyed Lazarus snapshot | 521 | 121 | 68 | 3 986 | 2 380 |

Every `GeometryBB` variant matched six symbols / 590 bytes, all already accepted.
Table totals cannot be summed because versions overlap on addresses, and matched symbol
counts differ from address counts due to aliases and identical bodies across units.

The 2003 version yielded **15 addresses / 771 bytes** absent from both the previous
geometry probe and accepted sources. Seven addresses are unique, totaling 343 bytes:

| Source symbol | Native VA | Size |
| --- | --- | ---: |
| VectorLerp | 004A2C00 | 51 |
| VectorLerp | 004A2DB0 | 68 |
| VectorEquals | 004A3830 | 38 |
| VectorEquals | 004A3858 | 30 |
| QuaternionMake | 004A5DCC | 27 |
| SinCos | 004A6624 | 16 |
| MaxFloat | 004A6C5C | 113 |

This justifies searching earlier revisions, not pinpointing the exact version.
771 bytes is ~0.026% of the pinned 2,997,258 denominator even if all candidates are
eventually accepted; this finding does not imply a quick path to 10%.

## Checking the DWScript Hypothesis

Original DWS II 2.0 (September 7, 2003) was downloaded and compiled retaining the
`TDelphiWebScriptII` constructor and related classes, yielding 1,037 `dws2` symbols in MAP.
46 symbols matched, **all 1–10 bytes long**: empty methods, getters, COM stubs, and other
indistinguishable short sequences. This does not confirm DWS II in the game (nor does the
probe guarantee linking every library function).

Across the entire archive (including demos/libraries), 646 class declarations were found,
overlapping game RTTI by name only on `TStack`, `TRegExpr`, and `ERegExpr`.
The game's `dsBase`/`dsProgram`/`dsCompiler`/`dsPasTokenizer` and 28 `TDS*` classes differ
from `dws2` units and have no matching `TDS` names in the archive. Form name `frmDWSDebugger`
alone does not prove DWScript. Another engine or heavily modified fork remains a hypothesis;
Dream Scripter is not established.

## Next Task: Identify ds* / TDS* and Locate Sources

Assigned by the user after the survey. This is a plan for follow-up work,
not a completed engine identification. DWScript, Dream Scripter, and an in-house
engine all remain testable hypotheses.

1. **Collect an engine fingerprint from the pinned EXE.** Record the full list of
   `ds*` units, `TDS*` classes, parents, sizes, VMT/RTTI, and available method names.
   Extract compiler diagnostics, grammar/keywords, version strings, copyrights, source paths,
   and unit-init references. Tie every finding to its VA and input SHA; never treat an absent
   string as proof that a library was not used.
2. **Search using rare signature combinations.** Start with `TDSPasTokenizer`,
   `TDSCompilerFuncCall`, `TDSCompileProgInfo`, `dsTypeArray`, `dsPasTokenizer`,
   and exact error messages across historical Git/SVN/CVS repos, SourceForge,
   Google Code Archive, author sites, and the Internet Archive. Identify the family first;
   do not conflate similar modern names with a matching engine.
3. **Catalog candidates and provenance.** For each library, record author, primary URL,
   version/date, license, archive commit or SHA, source availability, and Delphi 7 support,
   noting matching classes/units/messages alongside contradictions. If sources are not found,
   archive queries, links, and concrete gaps for follow-up.
4. **Verify top candidates by compilation.** Use pinned D7 and standalone probes retaining
   tokenizer, compiler, and program classes to match layouts/ABI, non-trivial full bodies,
   constants, and call graphs across historical revisions as needed. Generic getters,
   empty methods, and 1–10-byte matches alone never confirm a library.
5. **Document findings and next recovery scope.** Deliver a report naming the confirmed
   family and version/fork bounds—or a justified "unestablished"—plus a source catalog and
   reproducible probe. Only after verifying ownership and ABI should unclaimed functions be
   proposed for recovery via shared claims. Candidates, identities, and prebuilt DCUs do
   not increase accepted source coverage.

## Reproduction and Artifacts

From this worktree root with repo requirements installed:

```powershell
python decomp/experiments/library-survey-20261016/prepare_downloads.py --downloads .local/library-survey
python tools/recovery.py run --claim YOUR_ACTIVE_CLAIM -- python decomp/experiments/library-survey-20261016/survey.py --reference-root C:/projects/other/cossacks-deep --downloads .local/library-survey
```

`--reference-root` points to a configured checkout containing the pinned EXE/index/compiler
and previously prepared GLScene snapshot. The script writes only experiment artifacts.
The downloader checks SHA hashes of all three archives and extracts sources into ignored
`.local`; no third-party sources are added to Git. Snapshot provenance: `decomp/UPSTREAM.md`,
commit `9f4613144017cf2df2aaa6884adde2b948afccae`.

`report.json` stores binary/index/compiler/ledger hashes, all candidates, and the separate
DWS check, with DPR/MAP/`compiler.log` for all seven successful builds alongside (DLL/DCU
stay local). Re-compilation and identical GL candidate sets were verified; no new source
proof was accepted and the game was not launched.

Primary sources: [GLScene 0.9.1](https://sourceforge.net/projects/glscene/files/GLScene/GLScene%20v0.9.1%20Beta/),
[GLScene 1.0.0.0714](https://sourceforge.net/projects/glscene/files/GLScene/GLScene%20v1.0.0.0714/),
[DWS II 2.0](https://sourceforge.net/projects/dws/files/DWSII%20-%20Stable/V%202.0/).
