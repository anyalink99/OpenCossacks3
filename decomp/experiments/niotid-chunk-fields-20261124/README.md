# Branch fields composed on the published chunk rows

`work/niotid/rtl-vcl-scan-20261124` (6ed60e6f) added Pascal-derived string, typed and operand fields
to chunk rows of its base 0f39088e. The published `main` had since replaced those rows (wave 1/2,
class reflection), so the branch rows could not be merged directly. This step adds the branch's new
fields to the current rows instead: 438 fields in 15 chunks, **7,182 bytes**. The mixed build emits
each field from its text (`operand_storage_fields`, `typed_opaque_fields`, ShortString fields), and the
whole image stays byte-identical (`decomp.py mixed build --project recovered`, SHA-256 1a88936e…).

A branch field is taken only when it is new on the branch, does not overlap a field of the current
row or an installed code body, and the native image holds exactly the payload it emits; 274 bytes of
branch fields that overlap strings already owned by wave 1 are left out. `physical.py` is a new top
step in the ownership chain (`physical/inventory.py`): `prior_manifest` removes the added fields and
checks the restored rows against their recorded hashes, so the published producers below see their
own rows unchanged; `owners` claims each added field after comparing its payload with the image.
The provenance of each field (the Pascal declaration it comes from) is the branch experiment named
in `additions.json` (`evidence`); those proofs were frozen on the branch and are not re-run here.

    python decomp/experiments/niotid-chunk-fields-20261124/verify.py

Not taken: the branch's resource import tables (about 1.6 KB), which it rendered by rewriting base
assembly files that the published producer chain still pins.
