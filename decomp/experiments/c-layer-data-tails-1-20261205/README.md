# Compiled C data tails of the zlib and IJG layers, batch 1 (c-layer-data-tails-1-20261205)

The accepted C layers [c-zlib104-core-20261124](../c-zlib104-core-20261124/README.md) (zlib 1.0.4, Borland C++ 5.0)
and [c-jpeg6b-core-20261123](../c-jpeg6b-core-20261123/README.md) (IJG JPEG 6b, Borland C++ 5.6) compile their whole
`_DATA` segment (1,740 and 2,172 bytes) from the recovered C sources and replay its fixups at the native bases; their
proofs compare it with the native image but install only code rows, because source data adapters
(data-section-20261122 and successors) already owned most of the data. This batch owns the rest: the bytes of those
compiled segments that no producer owns yet (COORDINATOR extension Q-DATA13-1, see .local/wave13/DATA13/QUESTIONS.md;
the initialized-globals route installs the unowned DATA bytes of compiled Pascal layers in the same way).

| Gap (VA) | Bytes | C object | What |
| --- | ---: | --- | --- |
| 0x8F4043 | 5 | deflate.c | `" "` message literal + object padding |
| 0x8F40B9 | 3 | inflate.c | object padding |
| 0x8F40EB, 0x8F42D4, 0x8F4366 | 1+4+2 | inftrees.c | padding inside / after the object |
| 0x8F44B3 | 65 | trees.c | `static_l_desc`, `static_d_desc`, `static_bl_desc` (5 relocated pointers to `static_ltree`/`static_dtree` in BSS and the `extra_*bits` tables) + padding |
| 0x8F45AE, 0x8F45E2, 0x8F465A | 2+2+2 | infblock.c, infcodes.c, inffast.c | object padding |
| 0x8F4EB0 | 16 | jmemmgr.c | `first_pool_slop` / `extra_pool_slop` |
| 0x8F50C0 | 12 | jquant1.c | `RGB_order` |

Total 114 bytes (zlib 86, IJG 28), 11 chunks.

## Proof (`verify.py`)

1. Pins: this directory, the C producers (`combined_source_install.py`, `zlib104_source_install.py`,
   `address_link.py`) and every C source of both layers.
2. Both layers are compiled afresh from the manifest's layer settings by the same producers the mixed build uses. Each
   whole `_DATA` segment must equal the native bytes; its absolute fixups must be exactly the native HIGHLOW
   relocations inside the segment.
3. Every gap: compiled bytes == selection.json == native, relocated fields wholly inside, outside every installed row.
   With `--inventory`: each gap is one unowned inventory row.
4. Each chunk (`db` of the compiled bytes, generated from selection.json) is assembled by NASM and restores the
   inverted native bytes. The physical adapter re-checks pins, layer settings digests, assembly and image bytes.

`generate.py INV` selects the gaps (unowned inventory rows wholly inside one compiled segment). Compilers are found
like the mixed build finds them (`COSSACKS_BC50_ROOT`, `COSSACKS_BCB6_ROOT` or the checkout's `.local/tools`).

Not covered: source-edit and runtime stages (pending); full-EXE checkpoint (integrator). A C source edit that changes
these bytes needs `generate.py` + a new batch (the chunks hold the compiled bytes).
