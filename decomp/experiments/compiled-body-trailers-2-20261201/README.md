# Compiled body trailers, batch 2

Method, discover.py, physical.py and verify.py of [compiled-body-trailers-20261201](../compiled-body-trailers-20261201/README.md),
unchanged except for the chunk prefix `compiled_body_trailers_2_31/` and the module name, applied to the bodies
installed after batch 1 ran (base 60005bf87, inventory `.local/coverage30p15/physical`).

**2 pieces, 6 B, 2 layers**: `8d 40 00` after OnCallback143 (00703741, SteamEventRecords layer) and after
RenderImposterPool (00825FDD, round 332 layer), each the reader layer's fresh DCC32 compile. 69 pieces / 4,876 B
mismatch and stay native. compiled-body-heads would select the same 3 B at 00825FDD (head of sub_00825FE0); it is
not proposed separately (no other heads piece on this base).
excluded-reservations.json: VA spans of linker-alignment-fill-22 and compiled-literal-pools-2 (proposals).
