# GLScene extent routine 0x505D98 (source revision, no byte credit)

`GB00505D98.pas` is round 78's unit with the data stand-ins `dep_008F5C98/9C` replaced by GLScene's typed constants
cBigValue/cSmallValue (declared at unit level; GLScene declares them local to GetExtents). Eliminated dependencies: the
two data stand-ins. Behavior and source-edit tests: pending.
