# SynEdit 2.0.6 in a Local Copy of Cossacks 3

A fresh Delphi 7 build compiled `SynEditTextBuffer`, `SynEditSearch`, and
`SynHighlighterPas` into a single `SynProbe.dll`. Pinned compiler, DCU,
and source versions are taken from the standard project. Preparation uses a clean
source copy from [pascal-synedit78](../../recovered/pascal-synedit78/upstream)
and proofs from [fast-synedit-126](../fast-synedit-126/README.md).

| Unit | Matched from fresh MAP | Body and internal table bytes |
| --- | ---: | ---: |
| `SynEditTextBuffer` | 62 / 62 | 5 691 |
| `SynEditSearch` | 17 / 17 | 1 158 |
| `SynHighlighterPas` | 127 / 127 | 9 737 |
| Total | 206 / 206 | 16 586 |

The local overlay reuses 186 bodies from standard Pascal layers totaling
12,133 bytes plus the previously proven 10-byte `TSynEditUndoList.Unlock`.
The new batch adds 19 bodies totaling **4,443 bytes**, of which 2,333 are covered by
the fixed index and 2,110 lie outside it. In addition to methods, six
Delphi-generated initialization and finalization procedures totaling 179 bytes
and three unit table entries totaling 24 bytes are included. All 215 intervals totaling **16,789 bytes**
were poisoned in memory beforehand and restored from the fresh build.
The result matched the entire reference EXE byte-for-byte. SHA‑256:
`1a88936e831966dfb926b4d954d7ab0dcf42522351685850554803a4213f5040`.

Compilation, MAP parsing, ABI, full CFGs, and exact replay were verified for
all installed methods. Three forms not covered by the standard Delphi 7
boundary were checked with narrow dedicated rules: `finally` variants with ECX
and nested frames, two `except` handlers with proven resumption into
`@HandleAnyException`, and the compact jump table in `MakeMethodTables`.
The standard binder and historical proofs are preserved. Intervals were cross-checked against
the fixed index, local manifest, and local snapshots of two
remote refs. The shared claim for the standard layer is submitted via push
to the coordination branch. The applied layer resides in an isolated copy.
[evidence.json](evidence.json) preserves the ref snapshots, full new proofs,
owners, address fields, source hashes, and the list of all intervals installed
into the copy. This is a local experiment without credit in the accepted ledger.

## Sources of Discrepancies

| Probe | Exact bodies | Comparison result |
| --- | ---: | --- |
| Pinned profile `-$O+ -$R- -$Q- -$B- -$C-`, release sources | 202 | Four references to differing AnsiStrings remained, and the version property name and enum names differed in RTTI. |
| RTTI names only | 202 | Published property names, type name, and all nine enum values matched. Field offset, setter ABI, and default 8 confirmed in both builds. |
| `native-source` variant | 206 | All bodies matched, including the four consumers of modified strings, along with the checked RTTI fields. |
| `-$O-` | 0 | Code generation changed across all three units. For example, 185 bodies had different lengths. |
| `-$R+` | 147 | 24 bodies had different lengths. Remaining failures involved address shifts for which current historical bindings did not replay. |
| `-$C+` | 171 | Compiler carrier and absolute placements shifted. Part of the failures stemmed from these shifts and from the scope of specialized checks. |

In `native-source`, only a private copy of `SynHighlighterPas.pas` is modified:
`DelphiVersion/TDelphiVersion/dvDelphi*` are replaced with
`SynpasVersion/TSynpasVersion/dvSynpas*`. The `GetSampleSource` string in the EXE
contains only `{ Syntax highlighting }`, whereas the release source contains
a sample program. Three address operands in the registry procedures point to
paths with `Unicorn\Unicor` instead of `Borland\Delphi`. Replacing these literals
restored an exact match. These differences were established from the strings and RTTI
of both PEs without assuming a different upstream release.

Remaining address-field differences were resolved via historical replays,
VMT and typed calls, named Delphi RTL/VCL boundaries,
and resource identity across all languages. Specifically, streaming
`TStream.SetPosition`, the `TRegistry.Create` overload without an explicit argument,
and the Pascal highlighter registration call were bound to their actual native targets.

## Tables, Ownership, and Remaining Boundaries

- In `InitIdent`, 192 `TMethod` slots of 8 bytes each were verified: 73
  specialized and 119 filled with `AltFunc`. In `MakeMethodTables`,
  256 slots and all 213 bytes of the two jump tables and byte index were verified.
  These slots are initialized inside the instance by compatible constructor code.
- `Identifiers` and `mHashTable` occupy 256 and 1,024 bytes in native BSS.
  Their sizes, zero-initialized layout, explicit writer address fields, and
  call from the initializer are verified. The recompiled writer and initializer operate
  on the native storage. The three unit counters occupy four bytes each.
- For search, the methods building `CompTable` and `DelimTable` (256 bytes each)
  and `Shift` (256 four-byte entries) are verified. Case-folding comparison still
  receives local character-case rules from the RTL.
- The buffer owns its line items and managed `AnsiString`s. `TStream` calls
  use the caller's instance. `TSynEditSearch` stores the position within the search
  buffer. The string pointer passed to the `TSynPasSyn` scanner is valid for the
  lifetime of the buffer. Instance initialization and finalization follow
  Delphi 7 contracts and existing VMTs.
- Full SynEdit recovery requires reproducing the remaining 13 units
  (557 CODE entries in the fresh MAP, including already accepted layers), all VMTs, RTTI,
  and resource data, as well as closing boundaries with VCL/RTL and editor code.
  Published property names and the version enum of `TSynPasSyn` were compared.
  Ownership of full class metadata and all external dependencies remains
  in the mixed build. Static comparison is complete for all 206 methods
  of the selected trio and all of its known IDR entry points.

## Reproduction

From the root of branch `work/FG/synedit` on the same ref snapshot:

```powershell
$python = '.\.local\recovery-venv\Scripts\python.exe'
$probe = 'decomp/experiments/synedit-module-20261120/verify.py'
& $python $probe --check
& $python $probe --overlay
& $python $probe --variant rtti
& $python $probe --variant unoptimized
& $python $probe --variant checks
& $python $probe --variant assertions
```

Each command prints a new directory under `.local/synedit-module`,
containing the probe's sources, fresh DLL, MAP, compiler log,
and `comparison.json`. `--check` builds the variant with native names and strings
and verifies the new proof against the archive. Overlay commands save
`Cossacks3-SynEdit-local.exe` and `overlay.json` in the same directory.

Source-edit demonstration and in-game behavior testing remain pending. Editing requires isolating
the Pascal source, updating the proof or proving placement for an intentionally modified
body, building the mixed EXE, and testing the target scenario on an owned copy.
Supported boundaries are currently constrained to the same Delphi signatures, input
ownership, and fixed intervals. Standard commands and integration conditions
are described in [CONTRIBUTING.md](../../../CONTRIBUTING.md).
