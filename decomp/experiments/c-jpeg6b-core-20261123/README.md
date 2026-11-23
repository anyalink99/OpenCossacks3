# IJG JPEG 6b C core in the main build

The C core of Delphi 7's `jpeg.pas` (IJG JPEG 6b, 43 units) is now built from its C sources
in the mixed build. 290 rows cover 72,740 bytes of code at 0x4D440C–0x4E60E0, one row per native
index entry (61,524 bytes inside the fixed index, 11,216 outside it). The 176 bytes
inside that range already owned by earlier Pascal layers are left to them.

## How the bytes are produced

1. The sources in [`decomp/recovered/c-jpeg6b-core`](../../recovered/c-jpeg6b-core/README.md)
   are compiled by Borland C++ 5.6 (`bcc32.exe` from C++Builder 6 Enterprise disk 1),
   one unit at a time, with `-3 -a4 -pr -O2 -k- -d`. That is the profile
   [jpeg-6b](../jpeg-6b/README.md) found to reproduce the 43 objects shipped with Delphi 7.
2. The objects are laid out in the `{$L}` order of `jpeg.pas`, with Delphi's 4-byte
   alignment and code padding. Their FIXUPP records are replayed at the native code and
   data bases: segment-relative fields get absolute addresses, and calls get relative
   targets.
3. The eight externals that are not C publics (`_malloc`, `_free`, `_memset`, `_memcpy`,
   `_fread`, `_fwrite`, `_fflush`, `__ftol`) are Pascal bridge routines of `jpeg.pas`.
   They are declared native boundaries with no credit.

The producer is `compile_c_layer` in `decomp/toolchain/c3/combined_source_install.py`. The
mixed build calls it for every layer with origin `recovered_c` and profile
`bcc56-omf-replay-v1`. The rows' bytes replace the template bytes, the same way installed
Pascal bodies do.

## What the proof checks (`build.py`, `verify.py`)

- Both sections (72,916 bytes of code with padding, 2,172 bytes of data) equal the native EXE.
- The 275 absolute address fields are exactly the native `.reloc` entries in both sections.
  The 164 relative calls resolve as linked.
- 56 C publics named in the IDR map sit at the same addresses.
- Rows cover only code bytes that no installed layer or accepted ledger entry owns.
- The C data section is compiled and compared but not installed: source data adapters already
  own 2,144 of its bytes.

## Using it

```powershell
python decomp/experiments/c-jpeg6b-core-20261123/verify.py
```

The compiler is found through `COSSACKS_BCB6_ROOT` or under
`.local/tools/bcb6/Install/program files/Borland/CBuilder6` of this or an enclosing
checkout. Extract `Install/program files/Borland/CBuilder6/{Bin,Include}` from
`bcb_6_ent_en_disk1.iso` (`https://altd.embarcadero.com/download/C++Builder6/english/ent/`).
`bcc32.exe` and the 14 headers are pinned by SHA-256. The sources are the official IJG files
from Delphi 7's `Info/Extras/Jpeg/src`, without changes.

A same-length C edit (`jcparam.c` quality scaling) was demonstrated earlier in
[jpeg-6b](../jpeg-6b/README.md): it changes encoder output as expected. Within the mixed
build, an edit that keeps every object the same size can be built with `--allow-changes`.
Resizing a unit moves the following objects and needs a new layout proof. The full-EXE
behavior check of this layer is pending.

This software is based in part on the work of the Independent JPEG Group.
