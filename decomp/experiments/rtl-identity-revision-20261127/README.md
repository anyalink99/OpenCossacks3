# RTL identity revision (2026-11-27)

`revision.json` corrects the frozen IDR names of System record/array helpers (`@InitializeRecord`/`@InitializeArray`/
`@Initialize` swapped with `@AddRefRecord`/`@AddRefArray`/`@AddRef`, and `_FinalizeArray`). It is read by
[tools/d7_lifter/rtl_identity.py](../../../tools/d7_lifter/rtl_identity.py), which checks every entry against the native
image and System.pas (`python tools/d7_lifter/rtl_identity.py`). Moved here from `decomp/reference/` on 2026-11-28:
the publication input policy admits new inputs only in new experiment or recovered directories.
