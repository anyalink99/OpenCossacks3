# Delphi linker alignment fill

Delphi 7 starts every procedure and every string literal object on a four-byte boundary.
The gap after the previous item has a fixed content that depends only on its length and on
the following item: `90`, `8B C0` or `8D 40 00` before a procedure, zero bytes before a
string object. The mixed build now writes these bytes from that rule
([alignment_fill_install.py](../../toolchain/c3/alignment_fill_install.py)) instead of
copying them from the opaque template.

The rule is applied only between two items that the project already builds from source:
installed Pascal/C bodies and source string fields of chunk rows. The gap must end on a
four-byte boundary, lie inside the chunk's opaque reads of a chunk with a checked emission
route (`source_strings`), and its kind must match the following item. The generator
selected 11,505 gaps in 66 chunks, **23,047 bytes**. Gaps whose native bytes differ from
the rule (874 bytes) and gaps in chunks without the emission route (3,141 bytes) stay
native.

| File | Role |
| --- | --- |
| [generate.py](generate.py) | Selects the gaps and composes `source_alignment_fill` onto the chunk rows |
| [additions.json](additions.json) | Per chunk: prior row hash and the added fills |
| [physical.py](physical.py) | Ownership step: restores the prior rows, re-checks the rule and the native bytes |
| [proof.json](proof.json) | Pins of image, additions, installer and router |

The router `decomp/decomp.py` places the installer on top of the zlib chain. The ownership
step gives the earlier storage proofs the router without these two lines; it must hash to
the router they pin.

Every new source body adds its own alignment gaps; rerun the generator on a manifest without
fills after accepting new bodies. Not done: publication route, edited-image and runtime
checks.
