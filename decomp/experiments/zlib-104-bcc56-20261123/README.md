# zlib 1.0.4 with Borland C++ 5.6

A probe for direction "zlib by the JPEG route": can BCC32 5.6 (C++Builder 6, the compiler that
rebuilt the JPEG 6b core, see [c-jpeg6b-core](../c-jpeg6b-core-20261123/README.md)) reproduce
the nine zlib objects that Delphi 7's `ZLib.pas` links? It gives no source credit.

`probe.py` compiles each unit of zlib 1.0.4 under six profiles and compares its `_TEXT` with
the Borland object (FIXUPP fields masked), whole segment and per public.
[`results.json`](results.json) holds the numbers and the input hashes.

| Profile | Exact publics | Same segment size |
| --- | --- | --- |
| `-O2 -d` (JPEG profile), `-O`, `-O1`, `-5 -O2` | 0 | none |
| `-Od` | 0 | `inffast` |
| `-O -r-` | `adler32` (567 B) | `adler32`, `inffast` |

With `-O -r-` the other objects are close: `infcodes` 3,415 / 3,418 B, `infblock`
5,296 / 5,310 B, `infutil` 454 / 460 B. In `inffast` (same size) every difference is the order
of two independent instructions, for example `xor edx, edx` before or after
`shr [ebp-0x18], cl`. That is the instruction scheduler, which no source change controls.

The objects' OMF vendor comment says Borland C++ 5.0 (see [zlib-104](../zlib-104/README.md)).
BCC 5.5.1 and 5.6 schedule differently, so the next attempt needs Borland C++ 5.0 itself.
Searching source variants with 5.5/5.6 is not worth it.

    python decomp/experiments/zlib-104-bcc56-20261123/probe.py ZLIB_SOURCE_DIR BORLAND_OBJECT_DIR
