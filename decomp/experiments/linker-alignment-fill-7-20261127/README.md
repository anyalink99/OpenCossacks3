# Alignment between declared items (batch 7)
687 gaps contribute 1,413 bytes, next to the template-round bodies installed on 2026-11-27 (rounds 113-148). The rule, producer and checks are those of batch 6: each right-hand item begins at an installed Pascal procedure or a typed string declaration, each previous item ends at the gap in the physical inventory, and the fill is the Delphi code padding (or zeros before a string). Intervals reserved by other participants are omitted.

Run replay.py on this layer's materialized manifest to compile both witnesses, invert all selected gaps and exercise the production emitter. Run verify.py INVENTORY_DIR on the final physical inventory to check every owner and its immediate neighbours.
