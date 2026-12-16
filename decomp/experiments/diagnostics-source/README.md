# A0: Provenance of Merged Script Text

Static study from November 16, 2026. Owner `FG-source`,
claim `4573ee00-393e-4ed9-b0e4-d69825e5012f`.
Starting HEAD: `ce1e1fdd347c92e702a42b798b0873bba4d601e8`,
remote main at start of work: `892ef0d79b6e4aad2c7d9f282712d2004270ad67`.
Working clone/branch already recorded on the board:
`C:/cossacks-deep`, `work/FG/script-error-diagnostics-roadmap`.
No repeat `take` was executed.

This is the delivery of study **A0**, not an implementation of A or a change to contract G0.
No new Pascal bodies were installed; source credit gain is **0**.
Neither the game, DLLs, runtime fixtures, compiler, nor full EXE build were run.

## Result

An exact map must be built **during source selection and concatenation**,
preserving the bytes of the actually opened source and the boundaries of each insertion.
Exact provenance cannot be reconstructed from the final text and `//#include<...>` alone:
the marker omits the selected mod, can appear inside source code, and the initial
`code` block is transformed before files are appended. A more reliable basis for compiler
coordinates was also found: the absolute 1-based token position is stored in `Token +04`.
The proposal for B/G0 is to record it alongside the raw line/column pair.

For **directly appended files**, a content-preserving path without normalization was established:
`007089B8 → 0089A764 → 004C3618 / 004C32FC → stream`.
For the initial inline `code`, transformations were identified, but an exact reverse map
to bytes of the original parser/framework file still requires parser-node provenance.
This is an explicit uncovered case that must not be marked `exact`.

## Evidence and Reproduction

- [evidence.json](evidence.json): 30 addresses with working native-catalog ranges,
  SHA-256 of each range's bytes, disassembly, acceptance status at snapshot time,
  string literals, VMT slots, and reference-input hashes.
- [inspect.py](inspect.py): read-only collector/verifier for this evidence;
  `--write` writes only the new A0 package and a local pseudocode extract.
- [requirements.json](requirements.json): proposals and open questions for G0/A/B;
  this is **not** a shared interchange schema or installed ABI.

Pinned EXE: `decomp/game/cossacks.exe`, SHA-256
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.
Before analysis, `status` and `recovery.py sync` were run and HEAD ancestry from remote main
was verified. `native_index_v2.json` and the local accepted ledger are used only to classify
already-accepted bodies; they were not re-recovered. A0 uses an existing source resource claim;
no ownership of installable native ranges is claimed here.

```powershell
& .local/recovery310/Scripts/python.exe tools/diagnostics_workflow.py run A0 -- python decomp/experiments/diagnostics-source/inspect.py
```

The check re-reads the pinned EXE and compares its facts against `evidence.json`.
In this delivery, the command finished with `result=verified`, `functions=30`,
`native_execution=false`, exit code 0; the JSON handoff also parsed cleanly.
It confirms reproducibility of static evidence—**not** loader execution,
CFG completeness, or correctness of the future map. Catalog chunks may
omit EH tails; linear disassembly is not presented as a full recovery proof.
Pseudocode in `decompiled/_anonymous/{0070,0089,004c,0051}.c` was used for navigation;
the findings below were verified against instructions. For example, pseudocode for `0070816C`
drops the third argument and shows a spurious early `return`: native code saves `ECX` in `[ebp-0C]`
and continues the loop after cleanup (`00708886–0070888C`).
Delphi reference `Classes.pas` was read unmodified.

## 1. Framework Loading and Merging

| Address / witness | Established behavior |
| --- | --- |
| `00707DDC` | Reads the parser file, stores its name in object `+B0`; selects element 2 or an external `framework` and its element 0. Temporarily sets manager `+34 → +10` to 1, calls `0070816C`, restores the flag, and calls `007089B8`. Not a recursive textual include loader. |
| `0070816C` | When manager is available and parser is non-null, merges `files`, `protected`, `private`, `serialized`, `serialproc` from enabled mods. Walks manager list `+34` forward: `0070820E–00708232`, `00708886–0070888C`; skips entries with non-zero `+14` (disabled). |
| `007080A8` | Checks for an **exact AnsiString match** in list child `+10`. Duplicate names are skipped when merging a mod file list; no path normalization or case-insensitive comparison is performed here. |
| `00708501–00708554` | If the name is absent, creates element `*` in `files` and copies its `+10`. This extends the name list without recording the mod file's identity. |
| `007089F5–00708A17` | Fetches initial `code` via `00897A90` with flag 1; default is prior `Source +90`. Assigns the returned value to `+90`. |
| `00708A29–00708AB4` | Iterates `files` from `0` to `count-1`. Records the name in `Files +98`, then appends the seven parts listed below to source. Duplicate suppression is not performed in this loop. |

Exact concatenation (`00708A61–00708AAB`, `LStrCatN`, `count=7`):

```text
old_source + CRLF + "//#include<" + logical_filename + ">" + CRLF + read_bytes
```

Literals are confirmed by length-prefixed bytes: `00708E44=0D0A`,
`00708E50="//#include<"`, `00708E64=">"`, `00708E24="code"`.
No trailing newline is appended after the file contents; the `CRLF`
of the next insertion separates the next marker. For an empty or missing file,
the marker is still appended, so the read outcome must be recorded separately.
A duplicate name already present in the initial `files` list is inserted twice by the loader;
therefore source ID and **insertion occurrence ID** must be distinct.

## 2. Bytes, Normalization, and Inline Code

`0089A764` first checks existence, then opens a stream via
`004C32FC` (`DX=0040`, `CL=0`). At `0089A797–0089A7BE`, it queries stream size,
allocates an `AnsiString` of that length, and reads directly into its buffer. This function performs
no BOM decoding, Unicode conversion, `Trim`, or CR/LF replacement.
On a negative `exists`, it clears the string (`0089A7DE–0089A7E0`). A positive `exists`
does not guarantee a subsequent open/read will succeed; separate states are required.
Identity must bind to the returned stream bytes rather than a re-read of the logical path:
the file or resolver may change between operations.

Initial `code` takes a different path:

1. `00897A90` passes flag 1 to `008978C0`, using temporary list `00905320`.
2. `00897939–00897985`: reads `child +10`; if the first byte is `;`, strips exactly
   that byte, then appends the string to the list. If the node is absent, returns the default.
3. `00897AD8` invokes virtual `+1C` to stringify the list.
   Native `TStringList` VMT `00422A24` has `+1C → 004269FC` and `+2C → 0042716C`.
   `004269FC` and reference `TStrings.GetTextStr` join elements with `CRLF`
   **after every element**, including the last; literal `00426B20=0D0A`.
   Binding live `00905320` to this VMT under concrete initialization still
   requires a separate proof; the slot ABI alone does not establish it.

Even with this standard VMT, original line endings, stripped `;`, the parser-file node
location, and framework-override provenance cannot be recovered from the output string.
Either parser source ranges must be preserved, or inline text must be recorded as a distinct
snapshot with unknown physical-source attribution.

`007098A8` is a reverse **save/split** routine, not an exact provenance map:
it creates a `TStringList` (`00422A24`), calls `SetText` via `+2C`, scans each line for the marker,
joins preceding lines with `CRLF`, and writes via `0089A704`; text before the first marker
is written back to parser `code`. `SetText` (`0042716C`/reference) splits on `CR`, `LF`,
`CRLF` and stops at `NUL`. That roundtrip can alter line endings, lose trailing-newline
distinctions, and truncate after `NUL`. It must not be used for hashing or exact source snapshots.

## 3. File Selection and Mods

**List merging** must be distinguished from **stream lookup by name**.

- `0070816C` augments the parser from mods in forward list order, checking for the
  main descriptor (`+B0`) and/or external framework. It reads a specific mod entry
  via `00892B44` rather than the global read helper. The third argument `ECX` is the parser;
  the two-argument pseudocode is wrong here.
- `008941A4` resolves a name in the mod library in **reverse** order of list `+24`,
  skipping disabled `+14`, and picks the first matching file. It maintains a cache: `+08`
  normalized name, `+04` file index, `+0C` selected library entry.
  When manager `+10 != 0`, it returns no selection.
- `008940FC` normalizes paths via `004A17E8`, collapses `\` to `\`, and strips
  leading `.\`. Full semantics of `004A17E8`, case folding, and cache invalidation
  remain a boundary of this study and must not be replaced with Python assumptions.
- `0089428C → 00892B70` opens the chosen entry/index; the latter joins
  entry `+04`, separator, and name from entry list `+18`. `decompiled/mod.c`
  links manager `+34` to `ModLibrary` and `entry +14` to flag `dis`.
- **However:** the loader calls `004C32FC`, which first invokes callback
  `[008F4D3C]` if set. If no stream is returned, it proceeds through `004C398C`
  to manager packages `+38`, and then to a regular filesystem stream.
  `0089CE80` checks physical files before scanning packages, and scans packages
  from last to first. `Exists` (`004C3618`) similarly starts with `[008F4D40]`,
  then checks manager/filesystem/archive.

It is **not proven** that the current loader callback always points to
`0089428C`, what wrapper sits between them, or when the callback changes. Raw pointer
searches in `evidence.json` find references to callback cells and data aliases,
but do not establish callback ownership. Thus a blanket claim that "the last mod always wins
when loading a script" would be false. The winning open branch, root/library/package identity,
actual path/entry, bytes hash, and config snapshot must be logged. With an unknown resolver,
a position can be mapped accurately to captured bytes, but a specific mod **cannot** be claimed.

## 4. Includes and False Markers

Along the studied path, markers are comments and delimiters, not recursive include directives.
`00517CCC` skips `//` to `LF` and `{...}` to the first `}`; it neither reads files nor
maintains an include stack. `007089B8` processes a flat parser list. `00709724` matches
`CRLF + marker + CRLF` by regex and retains only names; `00709800` extracts names using
the unanchored regex `//#include<(.*?)>`.

Consequences: text containing such a marker inside a comment or string literal may be
misinterpreted by consumers as a boundary; LF-only marker text is parsed differently by the two
consumers; there is no filename escaping or explicit resume-parent/source offset. Repeated and
nested includes cannot be stack-reconstructed from these lines. An alternative preprocessing path
outside the studied loader is not ruled out; detecting it would require its own insertion event
carrying `parent occurrence`, source range, and return offset.

## 5. Coordinates and Exact Mapping

`00517400`: tokenizer position `+08=1`, anchor `+0C=1`, `Location +10/+14=0`.
`00517CCC`: `LF` in whitespace/comments increments `line +14` and writes
**the position of the `LF` itself** into `anchor +0C`; `CR` and `tab` do not increment `line`.
`00517490–005174AB` writes into the token:

```text
Token +04 = Position                  (1-based byte position)
Token +15 = Position - Anchor         (raw column)
Token +19 = Line                      (raw line)
```

Therefore, for ordinary tokens the first line has raw `line=0`, `column=offset0`;
after an `LF`, the first byte of the next line has `column=1`. Tabs occupy one byte,
CR-only does not start a new native line, and multibyte UTF-8 is not one column.
The string-literal scanner `00517A6E…` advances byte position without repeating
the line update from `00517CCC`; arithmetic relying solely on physical `LF` counts requires
input restrictions. This is another reason to preserve the absolute token position rather
than blindly applying `line+1, column+1` across all paths.

Proposed algorithm for A (after G0):

1. Capture an immutable snapshot of the `AnsiString` **actually passed to the compiler**,
   with hash and length; treat every mutation as a new snapshot. `00709000` checks
   `Trim` on a temporary string but passes the original `Source +90` to the compile wrapper.
2. For each append, record `[merged_start, merged_end)` in **0-based bytes**,
   source snapshot ID, occurrence ID, `[source_start, source_end)`, and kind.
   `CRLF`/marker/separators are synthetic; never hide missing file ownership.
3. B passes `Token +04 - 1` along with raw coordinates. For a direct segment,
   `file_offset = source_start + merged_offset - merged_start`.
   Verify bounds, single owner, hashes, and generation membership.
4. Derive display line/byte-column separately from the **archived snapshot**, not from
   whatever is currently on disk. Decoding and Unicode columns require a known encoding;
   when unknown, store raw bytes and surface the limitation.
5. Inline parser transformations require a piecewise deletion/insertion map and
   `parser node → original bytes`. Until available, return unknown physical source /
   exact position only within the generated snapshot, without fabricating a filename.

EOF positions, zero-length occurrences, synthetic markers, and unknown gaps are not
automatically attributed to the preceding file. At boundary `[a, b)`, byte `b`
does not belong to the segment. The nearest line is no substitute for an exact result.

## 6. Mandatory Test Cases for Future Verification of A

These are requirements for the future implementation, **not a runtime test report**.

| Case | What must be established |
| --- | --- |
| First/last line, EOF | Native base kept separate from display; EOF must not be folded into the preceding span. |
| Empty file / missing / failed read | Zero-length span and occurrence record; distinct statuses even when merged bytes match. |
| LF / CRLF / CR / terminal newline | Direct file bytes are untouched; inline `code` and save roundtrip are tracked separately. |
| Tab / non-ASCII / UTF-8 BOM / NUL | Byte offsets are preserved; encoding is not guessed; parser/lexer behavior is explicitly bounded. |
| Identical paths across mods | Actual resolver and winning source are recorded; logical name alone is insufficient. |
| Duplicate filename | Distinct occurrences; mod-list deduplication and repeats in the initial list are distinguished. |
| Marker inside file | Only observed appends create boundaries; regex never produces a trusted span. |
| Nested insertion / return | If another path does this, `parent occurrence` and explicit return source offset are required. |
| Inline `;` / parser node | Stripped byte and added newline are reflected; physical source line is not fabricated. |
| Recompilation / modified file | Old snapshot remains accessible; never overwrite it with new text under the same name. |

## Handoff and Open Questions

Machine-readable list: [requirements.json](requirements.json).
Top priorities are establishing the callback binding, parser-node provenance, and
aligning with B on preserving `Token +04`. Until then, the full source-file map
is not considered complete. This study does not alter G0, other packages, manifest,
ledger, `PROGRESS`, or frozen proofs; no shared integration/checkpoint is required here.

After local commit: `submit A0 --report decomp/experiments/diagnostics-source/README.md`.
Acceptance status is checked on the shared board rather than in this report. Integrator
feedback is addressed within A0. Moving to A is permitted only after `accepted`
for A0/G0 and once both submitted commits are in the ancestry of HEAD.
