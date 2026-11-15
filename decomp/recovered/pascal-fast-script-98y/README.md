# Terrain rectangle minimum and placement slope rejection

TTerrainSlope98.Minimum clamps an inclusive integer rectangle to the native grid
and returns its lowest Single sample. An empty rectangle retains the original
3.4e38 sentinel. RejectSlope rejects positions outside the placement's half-extent
bounds, then checks four orthogonal height differences against the original lower
and upper limits. Signed half extents, original comparison order, and repeated
Single sample reads are preserved exactly.

The terrain and placement types are borrowed native prefix views: terrain size at
+20/+24, sample rows at+98, placement dimensions pointer at+0C, slope limits at
+2C/+30. Dimension extents are+1C/+20. The row field reuses stage81's actual
TMapVertexRows element and row representation. No view allocation, owning-record
copy, resizing, array assignment, or lifetime transfer is performed. The full
native object layouts and surrounding generator ownership are not claimed.

Between004A6B30 resolves accepted CoverageGeometry.Between source without duplicate
credit. Integer Min004A6D10 and Max004A6D18 remain explicit native boundaries in
this layer. Compiler anchors are never installed or credited. Recovering the
remaining scalar helpers and generator ownership is the next dependency step;
this increment does not complete automatic terrain decoration or placement UI.

Edit TerrainSlope98.pas and reproduce exact baseline source/MAP/full-CFG/replay
through shared claim/run using
`python decomp/experiments/fast-script-98y/verify.py`. Rectangle traversal, bound
handling and slope policy are editable source. No full-image edited behavior,
placement fixture, natural game frame or ownership-lifetime test ran. Parent owns
aggregate main integration and publication.
