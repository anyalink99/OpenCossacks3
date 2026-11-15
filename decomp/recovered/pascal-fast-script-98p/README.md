# Terrain pattern tile, cliff and height rotations

Three exact methods replace431 indexed bytes. RotateTiles copies the real24-byte
TMapTerrainCell from ScriptMapTypes81 and rotates its four tile corners.
RotateCliffs preserves the full13-byte unmanaged payload while rotating both
four-byte corner/edge sets. RotateHeights rotates a2x2 Single height array.
Each method adds2*Pi once to a negative radian angle, converts it to degrees,
rounds its quarter-turn count and repeatedly permutes the preserved input copy.
The unused Self register is retained by class-method ABI; no object fields or
VMT are read and no source VMT is installed. Inputs are by-value copies and results
are caller-owned buffers of exactly24,13 and16 bytes; they contain no managed data.

These three implementations no longer come from binary code. Native angular
conversion004A6520 and rounding004A6A5C remain explicit boundaries; replacing those
with accepted source implementations is a separate dependency step. Pattern
application755F30, owning terrain storage and real rendering remain native and
outside this bounded increment. Byte record tails are preserved, not interpreted.

Edit TerrainRotations98.pas and reproduce source/MAP/full-CFG/replay through
shared claim/run: `python decomp/experiments/fast-script-98p/verify.py`. Only the
exact baseline is proven. No full-image edited behavior, natural terrain painting
or rendered-output validation was performed; this does not complete the subsystem.
