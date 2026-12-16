# Comparison of zlib 1.0.4 and Delphi 7 Streams

- `proof.json` links source declarations, fresh MAP, full CFG, and replay
  for 16 installed bodies. Ownership is checked against the index, local
  manifest, and ledger. Guarded run checks intervals against the remote ledger
  and shared claim.
- `core-comparison.json` compares nine C-core functions totaling 1,740 bytes.
  Delphi 7 re-linked them from the pinned stock `ZLIB.DCU`.
  All nine bodies matched byte-for-byte and passed strict CFG and address-field checks.
- From the `v1.0.4` tag archive, values of `cplens`, `cplext`, `cpdist`, and
  `cpdext` were read. All 488 bytes matched across source declarations, DLL, and EXE.
  References to each table were found in the pair of `inflate_trees_fixed` bodies.
  [Author archive](https://zlib.net/fossils/)

These nine matches belong to Borland-shipped objects. The core and table
comparison results earn zero source credit.

In a configured working tree with materialized manifest and reference EXE,
run under an active claim:

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/zlib-104/verify.py
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/zlib-104/compare_core.py PATH_TO_ARCHIVE
```

The second command uses the gzip snapshot of [tag v1.0.4](https://codeload.github.com/madler/zlib/tar.gz/refs/tags/v1.0.4).
SHA-256 is pinned in the script and report. Builds are created in temporary directories.

## Fresh C Source Compilation

[`c-source-comparison.json`](c-source-comparison.json) records building
14 C files of the historical release with Borland C++ 5.5.1 and ILINK32 5.00 using the
register calling convention ABI `-pr`. The sole edit touches the entry of test
`example.c`: it is declared `__cdecl` for invocation from console startup.
In both profiles the standard test verified compression and decompression, gzip, large
buffers, stream sync, and preset dictionaries.

| Profile | Exact bodies out of 25 candidates | Matched tables |
| --- | --- | --- |
| `-Od -k-` | 0 | 4, 488 bytes |
| `-O -r- -k-` | `adler32`, 567 bytes | 4, 488 bytes |

Comparison takes names from MAP and labels from IDR, bounding compiled EXE code
reads by the adjacent MAP symbol and original reads by fixed intervals. Three
split bodies received first-interval diagnostics. A full match is credited only
after strict instruction, CFG, and address-field checks. In the best profile,
at offset +21 of `deflateInit_`, the compiler emitted `push [ebp-0xc]`, whereas
the game EXE loads the value into EAX before `push eax`. In `inflate_trees_fixed`,
frame sizes already differ in the prologue: `0x4cc` vs `0x4e0`. The four tables
were verified against C declarations. In the fresh build, each table address is
confirmed by a relocation in `inflate_trees_fixed`.

The branch keeps the C core at native addresses. The next probe needs a new
fact about the Borland compiler version or flags, or differences in their C source.
One matching algorithm and standalone EXE tests justify further comparison, while
installing the core requires proof of its full code, tables, shared state, and
Delphi bindings.

To reproduce, prepare the archives
[zlib v1.0.4](https://codeload.github.com/madler/zlib/tar.gz/refs/tags/v1.0.4)
and [Borland Free Command Line Tools 5.5.1](https://webspace.science.uu.nl/~kouzn101/CONTENT/freecommandLinetools.exe).
The script checks both archives and compiler/linker hashes. 7-Zip unpacks the
distribution into a temporary directory.

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/zlib-104/compare_c_source.py ZLIB_ARCHIVE BORLAND_ARCHIVE
```

## Provenance of Borland Objects

`IdCompressionIntercept.pas`, contributed by Borland to the Indy project, identifies
version 1.0.4 and lists the exact same nine `.obj` files as Delphi 7's `ZLib.pas`.
In all nine files from the pinned Indy archive, the OMF producer comment reads
`Borland C++ 5.0`. Dependency records point to C files and directory
`c:\bc4\include`. `deflate.c` and `inflate.c` record December 10, 1996, while
`inftrees.c` and `trees.c` record July 24, 1996. These records reflect file dates.
Source C files and compiler command lines are absent from the found archive.
[Indy commit](https://github.com/IndySockets/Indy9/tree/853621a57783c731c0ec4b5cd8ea8546c3a2f675)
· [Shipped Pascal unit](../../reference/delphi7/Source/Indy/IdCompressionIntercept.pas)

After freshly linking these objects with original Delphi 7 `ZLib.pas`, 51 indexed
intervals totaling 29,319 bytes were checked. Across 108 `HIGHLOW` field positions,
relocation sites and types matched across all three images. All bytes outside
those fields matched across the Indy build, stock `ZLIB.DCU` build, and game EXE.
The four tables matched completely. This result links the compiler tag to the game
core, without establishing equivalence of every relocation target.
[Object comparison](borland-objects-comparison.json)

## Repeated C Build on Borland C++ 5.0

The archived `bcc32.exe` identifies itself as Borland C++ 5.0 for Win32.
Flags `-3 -a4 -pr -O -r- -k- -d` were tested as an experimental profile.
Objects and instructions confirm register calls for the core (`EAX/EDX/ECX`)
and `cdecl` at the `_memcpy` and `_memset` boundary. `fastcall` calls match `-pr`
used in the probe. Comments do not record the historical flag set or exact
compiler revision.

Both variants under this profile produced **1 exact body out of 25**, `adler32`
at 567 bytes, plus exact matches for all four tables. The public C release passed
the standard standalone example. The second variant was relinked with the Delphi 7
wrapper after a bounded reconstruction of allocator and message behavior.
In the original, `deflateInit2_` requires both callbacks, `inflateInit2_` uses
the supplied allocator, and `deflate` messages reference a single-space string
literal. Original objects do not reference `zcalloc`, `zcfree`, or `z_errmsg`.
This is additional evidence of divergence from the public C release.
The reconstruction linked cleanly; verification is limited to static comparison.
Proofs for installing the source core remain open.
[C build comparison](bc50-source-comparison.json)

To reproduce, use ZIP snapshots of the pinned commits
[Indy](https://codeload.github.com/IndySockets/Indy9/zip/853621a57783c731c0ec4b5cd8ea8546c3a2f675)
and [Borland C++ 5.0](https://codeload.github.com/earthsiege2/borland-cpp-ide/zip/68856aab0269a3f2ccc314c2b54380ed3979bf12).
Probes verify archive SHAs. The second probe also checks SHAs of `bcc32.exe`
and `tlink32.exe`.

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/zlib-104/compare_borland_objects.py INDY_ZIP
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/zlib-104/compare_bc50_source.py ZLIB_ARCHIVE BC50_ZIP
```

## Pre-Link Verification of `deflateInit_`

`deflate.obj` was compiled from public zlib 1.0.4 `deflate.c` with `bcc32.exe`
and `bcc32i.exe` from the same pinned archive. The script locates `@deflateInit_`
via `PUBDEF`, extracts instructions up to `ret` from `LEDATA`, and checks `FIXUPP`
fields inside the body. The reference comes from Indy 9's `DEFLATE.OBJ`.

| Build | Body bytes | First diff vs Indy |
| --- | ---: | --- |
| Indy 9 | 51 | |
| BCC32 with base profile, `-Od` instead of `-O`, or `-4` instead of `-3` | 49 | `+0x15` |
| BCC32I with base profile | 80 | `+0x04` |

All three BCC32 profiles produced identical body bytes. In Indy, two arguments
go through register `mov` and `push`. In BCC32, those arguments are pushed onto
the stack via memory-operand `push` instructions. In both objects the call
resolves via relative offset to `@deflateInit2_` in the same segment. BCC32I has
a different prologue and an internal `FIXUPP` at `+0x40`. Its OMF producer
comment reads `Intel Reference Compiler`, whereas BCC32 matches Indy's
`Borland C++ 5.0`. No exact profile was found among those tested. Comparison of
`deflateInit2_` and `inflateInit2_` was not run in this probe.

[Bytes, instructions, and flags](init-omf-comparison.json)

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/zlib-104/compare_init_omf.py ZLIB_ARCHIVE BC50_ZIP INDY_ZIP
```

## Pre-Link Verification of `deflateInit2_` and `inflateInit2_`

The probe uses the same `bcc32.exe` and baseline profile `-3 -a4 -pr -O -r- -k- -d`.
Bodies are extracted from `DEFLATE.OBJ` and `INFLATE.OBJ` via `PUBDEF` and `LEDATA`.
Padding `nop`s after `ret` are tracked separately. All outputs are compiled with `-c`.

**Source edits.** Under the baseline profile, the public release gives 699 and 332 bytes,
Indy gives 680 and 286. With the same flags, the previously recovered C edits yield
680 and 286 bytes. In `deflateInit2_`, Indy checks both callbacks and returns
`Z_MEM_ERROR` if either is missing. On work-buffer allocation failure, the message
references a single-space string. In `inflateInit2_`, Indy calls the supplied
allocator, removing auto-assignment of `zcalloc`, `zcfree`, and zeroing `opaque`
on that branch. These observations are reproduced by changes in `compare_bc50_source.adapt`.

**Compiler flags.** With adapted C sources unchanged, `-a1` instead of `-a4`
reproduces `deflate_state` field sizes and offsets from Indy. Specifically,
`sizeof(deflate_state)` changes from `0x16b8` to `0x16b1`, `w_size` from `+0x20` to `+0x1e`,
and `lit_bufsize` from `+0x1690` to `+0x168b`. `-OS` reproduces the ordering of
independent instructions in both bodies. For example, in `inflateInit2_` the
allocator call receives the same arguments and `test eax,eax` executes before
storing `state`, just as in Indy.
[Borland C++ 5 User's Guide, Pentium instruction scheduling](https://www.bitsavers.org/pdf/borland/borland_C%2B%2B/Borland_C%2B%2B_Version_5_Users_Guide_1997.pdf)

| Adapted build | Differing bytes in `deflateInit2_` | Differing bytes in `inflateInit2_` |
| --- | ---: | ---: |
| Baseline profile | 241 | 51 |
| `-a1` instead of `-a4` | 224 | 51 |
| Added `-OS` | 34 | 3 |
| `-a1` and `-OS` | 2 | 3 |

On the last profile, both bodies match after checking address fields by target.
All five differing raw bytes lie in relative call offsets to `deflateEnd`,
`deflateReset`, `inflateEnd`, and `inflateReset`. Targets are confirmed via
`PUBDEF`. `FIXUPP` points to the same strings, `adler32`, and `inflate_blocks_new`.
Internal branches were checked byte-for-byte. Outside these two bodies, the
`deflateInit_` wrapper still takes 49 instead of 51 bytes. Neither the historical
build command nor whole-`.obj` match is established.
[OMF specification, FIXUPP section](https://refspecs.linuxfoundation.org/elf/TIS1.1.pdf)

[Report with instructions, targets, and flags](init2-omf-comparison.json)

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/zlib-104/compare_init2_omf.py ZLIB_ARCHIVE BC50_ZIP INDY_ZIP
```

## Comparing Nine Core Objects Against Indy

BCC32 compiled nine C translation units from version 1.0.4 with allocator and
message edits from `compare_bc50_source.adapt`. Profile `-3 -a1 -pr -O -r- -k- -d -OS`,
`-c` only. Comparison parses `SEGDEF`, `PUBDEF`, `EXTDEF`, `LEDATA`, `LIDATA`, and `FIXUPP`.
For `_TEXT`, the unit of comparison is the interval between `PUBDEF` symbols or
section boundaries. A single interval may include static functions. Address fields
are matched by symbol, unique string contents, or position within a segment or
interval. Positional comparison diagnoses jump tables and local references.
Alignment tails are recognized as up to three `nop` bytes after a decoded `ret`.

| Module | `_TEXT` Indy / BCC32, bytes | Intervals with residual diffs / total |
| --- | ---: | ---: |
| `adler32` | 567 / 567 | 0 / 1 |
| `deflate` | 7,032 / 6,991 | 6 / 8 |
| `inflate` | 2,412 / 2,401 | 1 / 7 |
| `inftrees` | 2,441 / 2,307 | 4 / 5 |
| `trees` | 12,256 / 11,782 | 6 / 6 |
| `infblock` | 5,310 / 5,289 | 2 / 5 |
| `infcodes` | 3,418 / 3,409 | 1 / 3 |
| `infutil` | 460 / 454 | 1 / 1 |
| `inffast` | 1,174 / 1,174 | 0 / 1 |

Of 37 `_TEXT` intervals, five matched directly, five differ only in trailing NOPs,
four only in address fields, and two in both. 21 intervals remained. In Indy,
all `PUBDEF` entries in `_TEXT` are 4-byte aligned. Specifically, 15 entries of
the `inflate` jump table shifted by 11 bytes along with the function start and
point to the same offsets inside its body. In `inflate.obj`, an instruction
difference remains in the `inflateInit_` stream wrapper.

In both `*Init_` wrappers and `_memcpy` calls in `inflate_flush` and
`inflate_set_dictionary`, Indy loads arguments via `mov` and pushes registers.
The fresh build uses memory-operand `push`. In `inflate_flush`, load ordering
also changed in pointer comparisons. Large regions diverge in `trees`, `inftrees`,
`deflate`, and two decompression loops in `inflate_blocks` and `inflate_codes`.
For example, the local frame of `inflate_trees_fixed` is `0x4e0` bytes in Indy
and `0x4cc` in the probe. The exact cause of these differences remains open.

`_BSS` sizes and contents match across all nine objects. `_DATA` sections have
identical sizes; eight match completely. In `deflate.obj`, 10 bytes differ across
ten relocation fields of `configuration_table`. Both tables hold the same numeric
parameters and reference pattern to three local code points, which require
separate body matching. External symbol sets match across all nine modules.
`adler32.obj` and `inffast.obj` differ only in `COMENT` records.

[Report on all sections, intervals, and address fields](core-omf-comparison.json)

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/zlib-104/compare_core_omf.py ZLIB_ARCHIVE BC50_ZIP INDY_ZIP --objects-dir .local/zlib-core-104/core-omf-bcc32
```

## `inflate_trees_fixed` Stack Frame and `-Ov`

Control builds of `inftrees.c` and `trees.c` differ only by adding `-Ov` to
profile `-3 -a1 -pr -O -r- -k- -d -OS`. Source SHAs and prior edits match across
both builds. In the Borland manual, `-Ov` enables loop induction variable optimization.
[Borland C++ User's Guide, Induction Variables](https://www.bitsavers.org/pdf/borland/borland_C%2B%2B/Borland_C%2B%2B_Version_3.0_Users_Guide_1991.pdf)

| `inflate_trees_fixed` parameter | Prior profile | With `-Ov` | Indy |
| --- | ---: | ---: | ---: |
| Stack frame | `0x4cc` | `0x4e0` | `0x4e0` |
| Start of `unsigned c[288]` relative to EBP | `-0x494` | `-0x4a8` | `-0x4a8` |
| Stack loop pointers | 0 | 5 | 5 |
| Bytes from entry to end of `ret` | 402 | 455 | 455 |

In both `0x4e0`-frame objects, five loops hold their current write address in
`[ebp-0x18]`, `[ebp-0x1c]`, `[ebp-0x20]`, `[ebp-0x24]`, and `[ebp-0x28]`.
Each pointer increments by 4 after writing to the array. The prior profile uses
`[ebp + index*4 - 0x494]` inside the loops. The array size remains 1,152 bytes.
All 20 additional bytes are reproduced by the compiler switch with no new C edits.

In the `-Ov` body vs Indy, four bytes differ. Two belong to the `falloc` address
field described in `FIXUPP`; `falloc` code and its `_BSS` reference match. The
other two belong to relative call offsets to `huft_build` at `_TEXT+0` in both
objects. All other instructions and `FIXUPP` targets match. Indy has an extra
trailing `nop`.

The switch brought both modules closer. `inftrees` `_TEXT` grew from 2,307 to
2,429 bytes vs Indy's 2,441, and `trees` `_TEXT` grew from 11,782 to 12,227 vs
Indy's 12,256. The leading `huft_build` interval matched in length under `-Ov`,
leaving 38 comparable diffs outside matched address fields. In `trees`, the
region up to `_tr_init` now matches in length; two remaining bytes are local call
offsets at `+0x2b8` and `+0x2db` from `_TEXT` start. Matching bodies of those
targets and remaining parts of `trees` and `inftrees` remains open.

[Stack and module comparison report](fixed-stack-comparison.json)

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/zlib-104/compare_fixed_stack.py ZLIB_ARCHIVE BC50_ZIP INDY_ZIP
```

## `huft_build` Stack Frame and `tr_static_init` Call Targets

In `huft_build`, the BCC32 profile with `-Ov` reproduces Indy's bounds and
instruction types across the entire interval up to `inflate_trees_bits`. Of 39
differing bytes, one belongs to the relative call to `inflate_trees_free` (both
targets confirmed via `PUBDEF`). Of the remaining 38, one changes frame size from
`0x59c` in Indy to `0x5a0` in BCC32, and 37 are operand displacements relative to `EBP`.

Indy reuses `[ebp-0x58]` first for the pointer to `c[j]` in the length-count
completion loop, then for the pointer to `c[k]` during table construction. BCC32
allocates `[ebp-0x5c]` for the second pointer, shifting other affected slots by
four bytes. In each of the 37 instructions, all other bytes match. Testing `-Oe`
yielded the same machine bytes and `0x5a0` frame. The historical reason for slot
sharing remains open. [Borland C++ 5 User's Guide, Global register allocation](https://www.bitsavers.org/pdf/borland/borland_C%2B%2B/Borland_C%2B%2B_Version_5_Users_Guide_1997.pdf)

In `tr_static_init`, two differing bytes lie in relative call fields. Static
target names are confirmed by a separate `bcc32 -S` listing. Verification decodes
calls and compares target bodies up to `ret`, including internal branch bounds.

| Call in `_TEXT` | Target | Indy / BCC32 address in `_TEXT` | Body verification |
| --- | --- | --- | --- |
| `+0x2b8` | `gen_codes` | `+0x92c` / `+0x926` | 195 bytes, matched accounting for one call to the same `bi_reverse` |
| `+0x2db` | `bi_reverse` | `+0x2db0` / `+0x2d97` | 55 bytes, exact match |

All 772 bytes of `tr_static_init` match after verifying these two relative calls.
[Report with instructions and targets](huft-calls-comparison.json)

```powershell
python tools/recovery.py run --claim CLAIM -- python decomp/experiments/zlib-104/compare_huft_calls.py ZLIB_ARCHIVE BC50_ZIP INDY_ZIP
```

## Exact C-Core Build and Local EXE Substitution

Pinned BCC32 5.0 reproduces all nine Indy objects from zlib 1.0.4 with
`compare_bc50_source.adapt` edits under profile `-3 -a1 -pr -O2 -r- -k- -d`.
Each translation unit is compiled in its own process. Passing all nine files to
a single BCC32 invocation swaps the order of `mov edx,[ebp-4]` and `sub ecx,16`
at `_TEXT+0x1ba5` in `trees.c`; compiling separately yields an exact match there.
Comparison of all nine objects checks ordering and contents of all OMF records
outside `COMENT`, including `FIXUPP`, `PUBDEF`, and data sections. The tuned
profile reproduces Borland's output; the historical command line is not proven.

The script separately compiles a Delphi carrier with the fresh C objects and
verifies each section against independent OMF fixup application by name and
offset. The same algorithm builds the game core sections at native addresses.

| Section | EXE address | Size | Verification |
| --- | --- | ---: | --- |
| `_TEXT` | `0x497D28` | 35,080 | 153 absolute relocations and 89 external relative fixups, including Delphi bridges `_memcpy` and `_memset` |
| `_DATA` | `0x8F3F90` | 1,740 | 15 absolute relocations, four tables, and compressor configuration |
| `_BSS` | `0x9000FC` | 6,532 | Zero initial state and virtual bounds |

The test wipes both EXE file regions, writes output from the fresh `.obj` files,
and obtains the exact reference SHA-256. Indy records are used for verification.
Delphi links the generated `.obj` files, which also feed the substitution.
Local `--output` writes the verified copy. The input EXE remains the source of
all other sections and metadata. The main manifest and source coverage counter
remain unchanged.

A standalone Delphi program exercises 16 streaming scenarios across four
compression levels and buffers from 0 to 262,177 bytes, verifying stream writing,
reading, end-of-data, and position reset. Python independently decompresses the
produced streams. Changing the default level from 6 to 1 in a trial `deflate.c`
changes only `clDefault` output, making it byte-for-byte identical to `clFastest`.
The trial game EXE was not launched.

For local verification from cached archives with preconfigured BCC32 and Delphi,
run the command below. `--output` may be omitted to verify without writing an EXE.

```powershell
python decomp/experiments/zlib-104/verify_exact_c_core.py ZLIB_ARCHIVE BC50_ZIP INDY_ZIP --output COSSACKS_REPLAYED_EXE
```

[Hashes, sizes, targets, and streaming test results](exact-c-core-proof.json)
