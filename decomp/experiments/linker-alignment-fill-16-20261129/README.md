# Alignment between declared items (batch 16)
129 gaps contribute 280 bytes, mostly next to the read-only literals of literal batch 3
([pascal-literal-constants-3-20261129](../pascal-literal-constants-3-20261129/README.md)) and the template-round bodies of
rounds 203–213 (2026-11-29). The rule, producer and checks are those of batch 6: each right-hand item begins at an
installed Pascal procedure or a typed string declaration, each previous item ends at the gap in the physical
inventory, and the fill is the Delphi code padding (or zeros before a string). No gap lies in another participant's
active claim.

Run replay.py on this layer's materialized manifest to compile both witnesses, invert all selected gaps and exercise the
production emitter. Run verify.py INVENTORY_DIR on the final physical inventory to check every owner and its immediate
neighbours.
