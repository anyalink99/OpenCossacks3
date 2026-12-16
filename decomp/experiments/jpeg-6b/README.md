# Exact Local Build of IJG JPEG 6b

Delphi 7 statically links IJG JPEG 6b through `jpeg.pas`. In native
`jpeg_CreateDecompress` and `jpeg_CreateCompress`, the version constant is 62. The original
wrapper and all 43 `.obj` files from the official Delphi media are already stored in
`decomp/recovered/pascal-fast-script-98aa`. Object metadata points to Borland C++ 5.6.

The C sources and `jconfig.h` from `Info/Extras/Jpeg/src` on the same ISO compile
unmodified with `BCC32` 5.6 from C++Builder 6 Enterprise disk 1 using per-file flags
`-3 -a4 -pr -O2 -k- -d`. In a control run, `-r-` changed machine code and broke matching.
All 43 outputs match Delphi's objects in OMF record order and content outside `COMENT`,
including symbol tables and `FIXUPP`. `jfdctint.obj` and `jidctint.obj` contribute empty
sections, matching the shipped objects.

## What Was Verified

Fresh C objects were linked against original `jpeg.pas` in a standalone Delphi 7 build.
Independent link reproduction over `PUBDEF`, `EXTDEF`, `LEDATA`, `LIDATA`, and `FIXUPP`
produces the same sections as the DLL, and applying the same procedure at native addresses
reconstructs two regions of the game EXE:

| Region | Address in game EXE | Size |
| --- | --- | ---: |
| C code with alignment | `0x4D440C` | 72,916 bytes |
| Initialized C data | `0x8F4EB0` | 2,172 bytes |

Positions and values of all 439 address fields are verified: 275 absolute PE relocations
and 164 relative calls. The start of data is independently confirmed by 28 references at
known offsets in the source sections. Eight external targets resolve via Delphi MAP and
native names. The C objects contribute nothing to `.bss`. Both file regions are wiped first
and then populated from fresh `.obj` files; the resulting file matches the reference
byte-for-byte (other regions are copied from the reference EXE).

A standalone program tests `TJPEGImage` across six cases—baseline color, progressive color,
and grayscale JPEG at qualities 25 and 85—checking encoding, reading, decoding into `TBitmap`,
dimensions, contrast, and JPEG headers. A trial edit to `jcparam.c` substitutes quality 85
for 25: after rebuilding, the new quality-25 output matches the original quality-85 output
byte-for-byte while quality 85 remains unchanged. The temporary edit is not kept in the source build.

Substitution currently runs separately from the standard build. Manifest, ledger, and shared
checkpoint are unchanged, and the game EXE was not launched.

## Reproduce Locally

`source-inputs.json` pins provenance, filenames, and SHA-256 hashes for 57 JPEG files,
`BCC32.EXE`, and 14 compiler headers. Sources come from `Info/Extras/Jpeg/src` on the
[Delphi 7 Enterprise ISO](https://altd.embarcadero.com/download/delphi/d7/english/ent/delphi_7_ent_en.iso).
Compiler and headers come from `Install/program files/Borland/CBuilder6` on
[C++Builder 6 Enterprise disk 1 ISO](https://altd.embarcadero.com/download/C++Builder6/english/ent/bcb_6_ent_en_disk1.iso).
No installers are needed. Verification uses the pinned local Delphi 7 installation.

```powershell
python decomp/experiments/jpeg-6b/verify_c_core.py JPEG_SRC BCB6_ROOT --output COSSACKS_JPEG_EXE
```

`--output` may be omitted. The command writes only the new file and requires an exact
match against the [pinned report](proof.json).
