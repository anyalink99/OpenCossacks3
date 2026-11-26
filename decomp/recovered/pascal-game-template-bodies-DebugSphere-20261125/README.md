# Debug sphere wireframe

DebugDrawSphere sweeps latitude bands from +90 to -90 degrees and longitude from 0 to 360 degrees. It draws horizontal and adjacent-latitude edges using the game debug line renderer, preserving the original seam traversal and connection to the preceding vertex. The caller supplies center, radius, slice and stack counts and RGB. Radian conversion, paired sine/cosine and line submission remain named native bindings.

Run python decomp/experiments/game-template-bodies-DebugSphere-20261125/verify.py to compile and verify the complete MAP body, control flow and relocation replay. The editable module is DebugSphereGeometry.pas. Visual verification of edited tessellation counts by the full source-edit workflow remains pending.
