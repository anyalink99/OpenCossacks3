# paxCompiler identification survey — 17 November 2026

User-authorized comparison of available historical paxCompiler distributions
against the Cossacks `ds* / TDS* / x64_` scripting compiler. Initial resource claim
`f280c285-7889-4fde-873f-51e63c5c7562` was released when the user paused this task
to inspect underscript; research resumed under
`48310212-d222-4c77-95c7-0989779f1578`. Actor `codex`.

**Result: no matching paxCompiler version identified; 0 new accepted source
bytes.** This is evidence against a direct unchanged-distribution match for the
examined versions, not proof against a substantially renamed/modified ancestor.
No game image, accepted source layer, ledger, shared checker or historical frozen
proof was changed. No demo, carrier DLL or game was executed.

## Actual acquired versions

After initial HTTP 429 failures, the user requested a new Wayback connection.
The retry succeeded. Enumerated all archived vendor URLs, then queried
`www.paxcompiler.com/downloads/*` for status-200 ZIP responses collapsed by digest.
**All 17 distinct ZIP bodies returned by that recorded CDX query were downloaded.**
Each body matched the archive's base32 SHA-1 digest; local SHA-256 is also pinned.
These are vendor-origin captures, unlike an unverified third-party full-source copy.

| Version stated inside package | Build date | Material examined |
| --- | --- | --- |
| 1.5 | 7 June / 24 July 2007 | D5/D6/D7/D2005/D2006/D2007, BCB, FPC, VC++ and standalone tester variants |
| 2.9 | 14 April 2011 | Lazarus trial, `.ppu` and `.o` payloads |
| 3.0 | 14 October 2011 | Delphi 7 trial, DCUs and examples |
| 4.1 | 31 July 2014 | Delphi 7 trial, DCUs and examples |
| 4.2 | 12 October 2014 | Standalone PaxTester built with Delphi XE2 |
| 4.2 | 25 February 2015 | Delphi 7 trial, DCUs and examples |

The old tester archive also contains a nested demo readme labelled 1.4; its
top-level readme states 1.5. It is not counted as an independently established
1.4 engine distribution. Installer/catalog dates were not used as version proof.

The 17 ZIPs cover several target compilers of the same release, not 17 distinct
engine versions. **This does not exhaust every version ever released.** In
particular, intermediate 1.x and 2.x releases absent from this query have no
comparison input here. Version 2.9 was inspected as FPC objects and metadata;
its machine code was not compared as a Delphi 7 build.

[package-cdx.json](package-cdx.json) preserves the complete returned capture list;
[vendor-downloads.json](vendor-downloads.json) preserves payload hashes and URLs;
[package-markers.json](package-markers.json) preserves exact version statements,
payload manifests and FPC object evidence.

## Source, string and class evidence

The vendor trials mostly contain core **DCUs**, registration sources, examples
and help. They do not provide the core Pascal implementations. All relevant
`.pas/.inc/.def/.dcu/.ppu/.o/.obj/.lib/.exe/.dll/.bpl` payloads were searched for
the 37 native script class names, 28 native unit names and four additional markers.
**No package contained those selected markers.** This is a raw case-insensitive
scan, not a semantic proof that a private descendant is impossible.

Unpacked PE32 demos and DLLs were independently inspected for VMTs. Notable
inventories include 278 classes in the old PascalTester, 704 in the newer
PaxTester and 134 in PaxCompilerLib.dll. There are `TPaxCompiler`, `TPaxProgram`,
`TKernel`, `TParser` and `TEmitter` families, but no game-script class-name match.
Example DLLs without supported Delphi VMTs are explicitly unresolved, not negative
compiler-identification evidence.

The local VMT scanner supports 76-byte D7 and 88-byte later Delphi headers. Its
metadata offsets were independently cross-checked against all 37 saved game
classes; D7-only demo inventories were also compared with the unchanged historical
scanner. The old checker was not modified. [vendor-comparison.json](vendor-comparison.json).

## Four native-code trial probes

Linked each original vendor D7 DCU set into a new non-executed DLL with explicit
anchors for compiler construction, Pascal-language construction, program
construction and `Compiler.Compile(ProgramObject)`. Original vendor DCUs were
not edited. These are **binary-identification probes, never recovered-source credit**.

| Vendor trial | Retained pax* MAP symbols | Largest exact reference-free body match anywhere in fixed index | Largest masked body shape in script window |
| --- | ---: | ---: | ---: |
| 1.5 | 1,520 | 7 bytes | 45 bytes |
| 3.0 | 3,513 | 7 bytes | 19 bytes |
| 4.1 | 4,540 | 7 bytes | 19 bytes |
| 4.2 | 4,762 | 1 byte | 19 bytes |

All four linked inventories have zero native script class-name matches. Their
class layouts differ as well: trial `TPaxCompiler` is 64 bytes in 1.5 and 52
bytes in later trials; game `TDSCompiler` is 44. Trial `TPaxProgram` is 52/56
bytes; game `TDSProgram` is 128. Different names/layouts are independent evidence
against a direct unchanged match; aliases were not invented to force a proof.

Literal search covers independently bounded historical-index functions throughout
the EXE. Masked structural search is explicitly limited to `00517000–00536300`.
The unchanged `geometry_catalog` derives full reachable probe bodies from MAP
bounds and preserves opcode/register/scalar bytes. Masked call/address operands
remain unresolved candidates. Short empty/getter/destructor shapes do not
identify a library. [trial-probes.json](trial-probes.json).

## Third-party 4.2 source carrier

Also inspected the publicly exposed mirror
[cmx8818/PaxCompiler_4.2_D29](https://github.com/cmx8818/PaxCompiler_4.2_D29),
commit `46cc55d2ad4abf2443b53c3d277fe47bba83813a` (2026-07-19).
It has one exposed commit, 253 Pascal/include/def files, 303 lexical class names
and 111 lexical units. Its readme says registered 4.2, build 14 October 2014;
the repository includes later D29 adaptations. It is **not an authenticated
original 2014 vendor source distribution**. No game script class/unit/rare marker
matched. Generic whole-image names such as `TRegExpr` do not establish provenance.
[source-comparison.json](source-comparison.json).

The unmodified carrier failed to compile. Local, hashed comparison-only changes:

- restore syntactically corrupted ANSI Russian constants in `RegExpr2` from the
  already inspected repository TRegExpr source;
- use D7 `SysUtils.StrLen` instead of the later `AnsiStrings` namespace;
- enable optimization in `PaxCompiler.def` for the alternate comparison profile.

The resulting source carrier retains **4,557 pax* symbols**. It has 61 literal
candidate symbols, with a largest body of 28 bytes. Longer whole-image matches
are generic event getter/setters. Inside the script window, the only literal
candidate over 10 bytes is **11 bytes** at `0052F2AC`, corresponding in the mirror
to `TBreakpoint.Clear`: two fields set to zero. This does not establish the native
object's identity or ABI. Masked window matches are likewise small list/container
constructors and destructors, with unresolved callee/type identities.
[compiled-optimized-resources.json](compiled-optimized-resources.json) retains
all candidates and reference operands; none was promoted to a proof.

## Resource and verification limits

The private compiler snapshot lacks `Buttons.res`, `ExtDlgs.res` and `Controls.res`.
The successful comparison carriers use explicit **empty standard Win32 resource
headers only for these UI files**, with hashes recorded in every carrier report.
This permits static code linking; it does not provide functional UI resources,
constitute a real runtime build, restore game assets or earn source credit.
Nothing from these carriers was installed in the recovered game.

There was no full-EXE build, runtime test or source-edit behavior demonstration.
They are unnecessary for this research-only negative/ambiguous identification
result. Native index gaps, unretained functions, trial/registered differences,
unavailable historical releases and heavily modified private forks remain limits.

## Reproduce

Exact downloads, bare source mirror, source copies, DPR/DLL/MAP/log files and raw
network responses remain in ignored `.local/paxcompiler-survey-20261117/`.
Completed report integrity is checked without repeating historical compilation:

```powershell
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/paxcompiler-survey-20261117/verify.py
```

For a deliberate fresh comparison, after sync and a suitable resource claim:

```powershell
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/paxcompiler-survey-20261117/vendor_packages.py
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/paxcompiler-survey-20261117/analyze_vendor.py
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/paxcompiler-survey-20261117/package_markers.py
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/paxcompiler-survey-20261117/link_trials.py
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/paxcompiler-survey-20261117/compile_probe.py optimized-resources
& .local/recovery-venv/Scripts/python.exe tools/recovery.py run --claim CLAIM -- python decomp/experiments/paxcompiler-survey-20261117/summarize.py
```

Discovery commands can see a later upstream/archive state; pinned commits,
capture timestamps and payload hashes define this experiment. They do not grant
source credit or close the unknown vendor/version question. With no supported
source identity, the conditional game-source integration stage has not begun.
