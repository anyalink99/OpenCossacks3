# Source revision v2 of OSWObjectsLines-20261207: the lines classes' published sections (wave 14 ANON20)

No byte credit. The one accepted row of the published revision layer
pascal-game-template-bodies-OSWObjectsLines-20261207 moves into this v2 layer unchanged (owner decision Q-ANONI3: a
source revision may retire every row of an earlier revision layer):

| VA | Bytes | Revised layer | Symbol |
| --- | ---: | --- | --- |
| 0x877F38 | 1,752 | game-template-bodies-OSWObjectsLines-20261207 (its only row) | OSWObjects.TOSWLines.BuildList |

Changes against v1 (only declarations; the body text is unchanged):
* OSWObjects: TOSWLineBase, TOSWNodedLines and TOSWLines declare the published sections of their native TypeInfo
  (0x8746BC: AntiAliased, LineColor, LinePattern, LineWidth, Visible; 0x8748A8: Nodes, NodeColor, NodesAspect,
  NodeSize; 0x874AD4: Division, SplineMode, Options) in native PropInfo order, with the native defaults and stored
  specifiers. Readers are the declared fields (the native GetProc field offsets); writers and the two stored
  functions are dep_<VA> boundaries of installed bodies (0x877384, 0x8773A4, 0x8773C0, 0x8773EC, 0x877408, 0x877AA8,
  0x877AC0, 0x877B54, 0x877B70, 0x877BAC, 0x877E4C, 0x877E74, 0x877E8C), as the class witness routes declare them.
* OSWScene (companion): FREE20's OSWSceneRenderPoint2 text for TOSWBaseSceneObject's public properties (dep_<VA>
  boundaries of installed accessors), TOSWCustomSceneObject's public Hint and TOSWImmaterialSceneObject's published
  section (15 properties), byte-identical sections.

Purpose: with v1, the class witness routes compile this layer's TOSWLineBase / TOSWNodedLines / TOSWLines without
published properties (and TOSWImmaterialSceneObject as a member-less stub), so their ti.props rows veto the classes.
A scratch compile of the v2 units gives PropInfo lists equal to the native ones (names, order, field readers,
defaults, name indexes; accessor addresses differ as they must). Dry build: 1 fn / 1,752 B full_pascal_exact.
Generator: ANON20 lab C:/Temp/w14-ANON20-lab/mkrevL2.py (FREE20 mkrev81.py pattern). Resource claim f9f0c9ee
(.local/wave13/ANON20/claim-rev-OSWObjectsLines2.json). Behavior and source-edit tests: pending.
