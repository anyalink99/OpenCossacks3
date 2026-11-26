# Terrain scatter placement

The XHeightField nested scatter routine at 00815BA0 samples four heights, rejects abrupt differences, chooses geometry and orientation, and submits vegetation through borrowed native scene objects. The position arguments refer to caller-owned Single coordinates. The sibling in round 93 has different selection and spacing behavior. The lexical wrapper supplies the parent frame layout and helper bindings. Only PlaceSample receives source credit. The coordinate pointer self-assignments preserve Delphi 7 register selection.

Edit TerrainScatter.pas to change placement. Run build.py and verify.py for an exact baseline. Native dependencies include the outer state, height query, geometry operations, and render submission. Changed-source full build and in-game rendering remain pending.
