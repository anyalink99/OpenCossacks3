# Delphi Initial Fields and Ordinal Tables

24 regions totaling 112 unique bytes have been integrated into the main build. They cover class and VCL initial fields, drawing and window flag tables, button variants, and two sparse-array tables from `Grids`. Occupied address ranges were excluded at the claims stage. Eight bytes of `ComCtrls.DownMessage` are already emitted by the existing build.

For each region, `verify.py` compiles the corresponding Pascal project fresh and verifies the declaration, data bytes, and MAP. An independent address is anchored by an operand from an accepted procedure matched against its full body hash. Inverting all 112 bytes in a separate `opaque.bin` validates the standard mixed-build path. The canonical inventory preserves previous entries and counts the new ranges once.

The mapping of fields to Pascal files is recorded in `proof.json`. Behavioral verification after changing values remains pending.
