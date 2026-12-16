# Historical GLScene: Extended Search, October 25, 2026
Portable export prepared for local main integration. Original survey commit: `e6e69a00d9d7b359a8f0be5bdca4ec6c393ea158`.
`summary-portable.json` and `artifact-receipt-portable.json` retain the historical
results and original-file hashes. Compiler diagnostic text is omitted and
workspace prefixes are relative. The original frozen reports and local archive
are unchanged. No new recovery coverage or new historical archive verification
is claimed by this export. Raw scanner output belongs only in ignored ARTIFACTS.


Task: search older versions of the game's modified GLScene and evaluate
bulk source matching against the pinned EXE. The game was not launched,
and production sources and the accepted ledger were not modified.
**Accepted new coverage: 0 bytes; overall metric remains 1.638731134%.**

## Inputs and Method

Ten variants were downloaded: official 0.8.2 (2001), 0.9b (2002), 0.9.1 (2003),
1.0.0.0714 (2006), Lazarus 0.9.1.2/0.9.1.6 (2005/2006), plus dated CVS/SVN
snapshots from late 2002, late 2003, June 2004, and June 2005.
History came via the `svn2github/glscene` mirror; that records archive provenance,
not the exact version of the game's fork. Full URLs, commits, and SHAs are in
`archives.json` and `history-archives.json` inside the local archive.

Search sources:
- https://sourceforge.net/projects/glscene/files/GLScene/
- https://sourceforge.net/projects/lazarus-ccr/files/GLScene/
- https://sourceforge.net/projects/lazarus-ccr/files/OldFiles/
- https://github.com/svn2github/glscene

Pinned Delphi 7 compiles geometry, `GeometryBB`, `PersistentClasses`,
`VectorLists`, `XCollection`, `GLScene`, and `GLObjects`. Typed anchors retain public
geometry routines; class anchors retain VMTs and reachable dependencies (the latter does
not guarantee keeping every non-virtual library method). No produced DLL is executed.
Full body sizes and closure are determined by existing `geometry_catalog.probe_spans`,
independently of game code sizes.

Comparison preserves instructions, registers, constants, field offsets, and internal
branches. For structural candidates, existing `structural_body` isolates only direct calls
and address operands with relocation evidence; all their targets are preserved explicitly
and remain unproven. The checker was not modified.

For the 2003/2004 snapshots, separate derived `*-winpaths` trees were created, changing
only include-path separators. In the 2003 snapshot, a byte-identical `GLScene.inc` was
placed beside `GLCrossPlatform` for the `$include ../...` spelling. Original trees remain
untouched; `winpaths-adapter.json` records all changes. This is purely DCC32 file-input
compatibility, not algorithm modification.

Three missing genuine VCL resources (`Buttons.res`, `ExtDlgs.res`, `Controls.res`) were
fetched via exact HTTP byte ranges from original Delphi 7 media. `vcl-resources.json`
stores offsets, sizes, and SHAs; the full ISO hash was not checked. Nothing was installed
into the main toolchain. Initial failures remain in the scan reports. Lazarus archives
did not compile under D7 due to FPC directives and include layout; that is an absence of
compilation output, **not zero matches**. 0.8.2 GLScene also failed to build due to an
incompatible `GLScreen`; its geometry and lists were checked separately.

## Deduplicated Results

Each address and overlapping range is counted once, excluding any overlap with the
current accepted ledger. Different versions or names of the same body are never summed.
"Unique" below means a single address inside the scanned index, not a proven name,
provenance, or absence of identical code outside the index.

| New candidate tier | Addresses | Bytes | Share of fixed index |
| --- | ---: | ---: | ---: |
| All, including ambiguous | 1 294 | 38 094 | 1.27096% |
| Single address | 272 | 17 952 | 0.59895% |
| Of which literal, no address references | 74 | 2 065 | 0.06890% |
| Literal, at least 16 bytes long | 52 | 1 818 | 0.06066% |

All rows are candidates, not accepted Pascal sources. They include upstream inline ASM,
generic getters/RTL routines, and identical implementations across different methods;
library ownership requires verification. Matches outside the index were not searched.
Even the 17,952 bytes cannot be automatically added to coverage.

After scanning full `GLScene`/`GLObjects`, 1.0.0.0714 yielded the most unique new bytes
(14,118); 0.9.1 gave 12,154, late-2003 gave 12,265, and June-2004 gave 12,717, with
overlapping sets. In the standalone geometry probe, 0.9.1 outperformed 2006. **No single
exact matching version was found.**

Promising large Pascal candidates include `MatrixDecompose` (`004A5218`, 1,079 bytes),
`QuaternionSlerp` (`004A6FA4`, 334), and `ExtractFrustumFromModelViewProjection`
(`004A7D00`, 293), whose address dependencies are not yet proven. Literal candidates
include `TGLBitmap32.SetAlphaFromIntensity` (`004C275C`, 71) and
`TPersistentObjectList.IndexOf` (`0089DF38`, 71). The next substantive step is to verify
ABI/ownership and close dependencies for linked groups of these candidates, followed by
strict `prove_body`, main EXE integration, and a byte-exact build.

## Artifacts and Reproduction

Full local archive on this machine: `.local/glscene-survey-20261025`.
It holds source ZIPs, original and adapted sources, DPR/DLL/MAP outputs, compiler logs,
explicit candidate references, failures, `summary.json`, `candidate-catalog.json`, and
the SHA manifest. Frozen reports were not overwritten.

After standard setup/sync and a narrow maintenance claim, using the same verified inputs in `ARTIFACTS`:

```powershell
python tools/recovery.py run --claim CLAIM_UUID -- python decomp/experiments/glscene-revision-survey-20261025/scan.py --artifacts ARTIFACTS --mode both --label=-fresh --only 091 1000714
python decomp/experiments/glscene-revision-survey-20261025/summarize.py --artifacts ARTIFACTS
python decomp/experiments/glscene-revision-survey-20261025/freeze_artifacts.py --artifacts FROZEN_ARTIFACTS
```

For a new run, copy inputs to a separate directory so the frozen archive is never overwritten.
The manifest checks artifact integrity and is not a source-recovery proof. Compilation and
summary scripts are kept on this task branch; nothing was published to `main`.
