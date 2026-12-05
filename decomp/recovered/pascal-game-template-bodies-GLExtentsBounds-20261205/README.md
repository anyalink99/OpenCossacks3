# Two GLScene extent routines 0x4F2DAC/0x509758 (source revision, no byte credit)

`GB004F2DAC.pas` (round 90, GLMesh-style vertex list extents) and `GB00509758.pas` (round 133, GLVectorFileObjects-style
mesh list extents) are the rounds' units where the two seeds each routine starts from are GLScene's typed constants
cBigValue: Single = 1e50 and cSmallValue: Single = -1e50 (+Inf/-Inf in a Single, as natively; names, type and values
from GLScene's GetExtents). GLScene declares them local to GetExtents; here they are unit-level (question Q-DATA11-1).
Eliminated dependencies: the `dep_008F5BDC/E0` and `dep_008F5CB4/B8` data stand-ins. Behavior and source-edit tests:
pending.
