# Visible terrain borders

TXTerrainBorders implements its inherited render slot at VMT byte offset 152. RenderVisibleBorders visits eight border patches. It checks each patch's bounding sphere against the render context before submitting geometry, and brackets drawing with the active environment effect when available. The accepted unculled border method in round 100 supplies the matching mesh generation and graphics-state operations. This slot has two Boolean arguments and the original epilogue releases the stack argument.

The context, terrain, material and effect objects are borrowed native views. The routine owns only its automatic variables. The two native nested helpers bind by MAP symbol to the original implementation; their probe declarations carry no source credit. Native boundaries also include the matrix/vector operations, scene visibility, effect and graphics API calls. The verdict covers the entire 23,451-byte method, its reachable CFG and exact replay.

Edit TerrainBorderRender.pas to adjust patch selection, geometry or effect dispatch. Run the experiment's build.py and verify.py for a byte-preserving rebuild and follow CONTRIBUTING.md for the whole-image checkpoint. A changed-source whole-image rebuild and an in-game terrain rendering check are pending.
