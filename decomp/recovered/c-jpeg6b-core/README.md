# IJG JPEG 6b C sources (Delphi 7 jpeg.pas core)

The unmodified C sources and headers of the Independent JPEG Group's JPEG library, release 6b,
as shipped in Delphi 7's `Info/Extras/Jpeg/src`. The mixed build compiles them with Borland
C++ 5.6 and links them at the native addresses of `jpeg.pas`. See
[the experiment](../../experiments/c-jpeg6b-core-20261123/README.md).

This software is based in part on the work of the Independent JPEG Group. The library's
license terms are in its original distribution (README of jpeg-6b, "LEGAL ISSUES"): the code
may be used, copied, modified and distributed provided this notice is kept in the
accompanying documentation.

To change behavior, edit a `.c` file here and rebuild the mixed EXE with `--allow-changes`.
Same-size object edits keep the layout; any size change needs a new layout proof.
