# DWScript: SourceForge releases and Git history, 17 November 2026

User-authorized search for the closest upstream source to the game's scripting
compiler, followed by exact recovery if a source identity can be established.
Actor `codex`, resource claim `d9a78465-e3fc-4041-9093-5277c472c411`.
This is a new experiment; the October evidence remains unchanged.

**Result: no closest version identified; 0 new accepted source bytes.**
The inspected distributions do not yet provide a defensible source-to-native
mapping for the game compiler. This does not exclude a substantially rewritten,
renamed, private or missing historical fork. The assertion that a particular
DWScript version was used is not established by these results.

## Downloaded and inspected

The [SourceForge file tree](https://sourceforge.net/projects/dws/files/) was
inspected first, recursively covering `DWSII - Stable`, `OldFiles` and
`DWSII - Stuff`. Downloaded **13 ZIP archives**: eight core source distributions
and five add-on/demo archives. SourceForge-provided SHA-256 values matched every
download. Folder listings, download URLs, original per-file hashes and lexical
results are preserved in [sourceforge.json](sourceforge.json).

Then cloned the complete exposed repository at
[EricGrange/DWScript](https://github.com/EricGrange/DWScript), without a shallow
history limit: **4,438 reachable commits**, with root commit
`c046510724b3d94fe91cff882dd69310073c3153`, dated 2010-08-23.
Default master was `1dbf8a90329cc3f2638516e89c0668f916c1ddb9` (2026-05-16).
All exposed branches and tags are recorded; the counts include side branches.

Compared **34 distinct snapshots**: quarterly cuts in 2013–2015, annual context
from 2010 onward, all eight exposed tags and master. The requested quarterly
2013–2015 commits, exact timestamps and archive hashes are in
[github-snapshots.json](github-snapshots.json). Each source file is hashed;
per-snapshot file manifests are summarized with a deterministic manifest SHA.

In addition to sampling, scanned **every reachable historical `.pas`/`.inc`
blob**: **13,269 distinct Git objects / 1,114,358,728 bytes**. Neither the 37
native class declarations, the 28 unit declarations nor the nine selected rare
markers matched. The scan includes intermediate revisions and side branches,
not just the 34 snapshots. [Full-history result](all-history.json).

All 47 archive comparisons also found zero exact Pascal string-literal matches
of at least 15 characters against the saved native research window. This is a
literal lexical comparison: concatenated/computed strings, localization and
changed diagnostics are not normalized. Comments and forward declarations can
participate in the name scan; zero matches are not an ancestry proof.

The Git history begins in 2010; this experiment does not supply missing earlier
development history between SourceForge distributions and that import.
The Google Code/SVN predecessor and private game changes remain possible gaps.

## Fresh machine-code probes

Compiled constructor-retention DLL probes with the repository's pinned Delphi 7.
**No downloaded demo, DLL or game was executed.** Eight core variants produced
fresh DLL/MAP files. The complete original compiler outputs, commands, artifact
hashes, complete-body literal findings and address-masked structural findings
are retained in the `compiled-*.json` reports.

| Core source archive | Retained dws* MAP symbols | Literal-matching symbols | Largest literal body |
| --- | ---: | ---: | ---: |
| `dws161src.zip`, core without VCL wrapper | 137 | 4 | 4 bytes |
| `dws2s10.zip`, DWS II 1.0 small | 511 | 25 | 10 bytes |
| `dws2l10.zip`, DWS II 1.0 large | 511 | 25 | 10 bytes |
| `dws2src11.zip` | 594 | 28 | 10 bytes |
| `dws2src12-20030116.zip` | 586 | 29 | 10 bytes |
| `dws2src20-20030501.zip` | 984 | 40 | 10 bytes |
| `dws2src20-20030503.zip` | 984 | 40 | 10 bytes |
| `dws2src20-20030907.zip` | 1,040 | 46 | 10 bytes |

Unmodified archives and all failed compatibility attempts are preserved. DWS II
1.0 needs its existing `NEWVARIANTS` switch enabled because its include recognizes
Delphi 6 but not Delphi 7. DWS 1.6.1 needs `Variants` imports in callers and
`SysUtils.TMethod` changed to the independently inspected Delphi 7
`System.TMethod`. Its full VCL probe then stops on unavailable `Buttons.res`,
`ExtDlgs.res` and `Controls.res`; the successful core probe uses the release's
own `DWS_NO_VCL` switch. Every local source change has before/after hashes.
Original archives were not edited. These are probe accommodations, not game fixes.

All **34 Git snapshot constructor probes failed with unmodified sources** under
the pinned Delphi 7. Errors include newer `$RTTI`/conditional directives, record
methods and unavailable `IOUtils` or namespaced `System.*` units. Failures are
recorded in [compiled-github.json](compiled-github.json). They are **not negative
machine-code match results**. Porting the full modern Unicode/runtime model to
D7 would substantially change the comparison input and was not treated as a
source identity. The lexical comparisons and complete historical marker scan
remain valid independently of those compilation failures.

The December 2013/2014/2015 snapshots use `UnicodeString` in the tokenizer and
`TdwsJITx86` in `Source/jitter/dwsJITx86.pas`; exact lines and file hashes are in
[summary.json](summary.json). The game fingerprint instead has `dsPasTokenizer`,
`TDSCompiler`, `x64_Instruction`/`x64_Linker` and the inspected AnsiString/x87
path. This demonstrates material adaptation would be needed; it does not prove
that an ancestral relationship is impossible.

## Why longer structural matches do not identify a version

The unchanged `geometry_catalog` checker preserves opcode/register/scalar bytes
and masks only explicit direct-call and relocated address operands. It checks
complete reachable bodies against independently indexed native bounds. Even
with those stricter shape constraints, common Delphi templates match:

- `TDelphiWebScriptII.GetVersion`, 17 bytes, has **126** possible native matches.
  At `0052F5C8`, the probe returns `2.0.beta.1`; the game returns `x64 Compiler`.
  The generic constant-string-return pattern cannot identify this as GetVersion.
- `dws2Tokenizer.TState.Create`, 59 bytes, has seven possible native matches.
  The source creates `TList`; `0052250C` instead refers to independently named
  `TDSList`/`TPersistentObjectList` metadata and its different constructor.
  Masking a callee does not establish callee or ownership equivalence.
- The 19-byte caption getter candidate at `0051FFFC` and the 45-byte destructor
  candidate at `0051934C` are already covered by the accepted ledger. They cannot
  earn duplicate credit or establish library provenance.

The largest structural candidates in the script research window are 59 bytes;
none was promoted to a named source identity. Details and unresolved references
are retained, including matches elsewhere in the EXE. No compiler, checker,
accepted ledger, frozen proof, installed Pascal layer or game EXE was modified.

## Reproduce and verify

Archives, the bare upstream repository, compiler source copies, DPR/DLL/MAP/logs
and raw listings are under ignored `.local/dwscript-survey-20261117/`.
Reports are tracked research evidence, not accepted source proofs. Full-body
search uses the historical fixed index; absent entries and functions not retained
by the constructor probe are not exhausted by this experiment.

From a configured checkout, with an active shared resource claim:

```powershell
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/dwscript-survey-20261117/survey.py sourceforge
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/dwscript-survey-20261117/survey.py github
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/dwscript-survey-20261117/history_scan.py
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/dwscript-survey-20261117/compile_probes.py sourceforge
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/dwscript-survey-20261117/compile_probes.py sourceforge-compat-d7
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/dwscript-survey-20261117/compile_probes.py sourceforge-compat-novcl
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/dwscript-survey-20261117/compile_probes.py github
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/dwscript-survey-20261117/summarize.py
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/dwscript-survey-20261117/verify.py
```

`survey.py` is a discovery command: a new clone can discover new upstream refs.
For this recorded experiment, reuse the stated archive hashes and pinned Git
commits/refs; a later upstream state is a separate research result. The cached
bare clone and ZIPs retain this experiment's exact inputs. On another checkout,
recreate `git archive --format=zip` from the recorded commits. The integrity
verifier reuses completed scans and compiler evidence; it does not claim to
recompile or rescan all history. A fresh scan/probe is a separate command above.

The conditional recovery stage has not started: no upstream version can yet be
bound to the game with sufficient evidence. Next useful evidence is a matching
historical/private fork or a nontrivial tokenizer/compiler/encoder body with its
types and callees established. More empty methods or masked generic templates
will not resolve that gap. Full-EXE and runtime checks are unnecessary for this
source-research-only result.
