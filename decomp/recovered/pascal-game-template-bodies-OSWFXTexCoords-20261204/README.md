# OSWFountainFX / OSWParticleFX texture-coordinate tables (source revision, no byte credit)

`OSWFountainFX.pas` and `OSWParticleFX.pas` are the round-119 unit GB0087AA58 and the round-92 unit GB0088D440
unchanged except for the unit names (the IDR unit names of the two bodies) and the tables they address: the
`dep_008FAEC0/dep_008FAEE0` and `dep_008FAFB8/dep_008FAFD8` variables are now typed constants with descriptive names
(owner decision Q-DATA9-1; the original identifiers are not evidenced - value, type and placement are proved by the
compile). The fountain uses a quad (0,0)..(0,1) or one of four 2x2-atlas quads; the particle system the same as
4-corner records of 8 Singles.

Eliminated dependency: the four `dep_<VA>` data stand-ins. Remaining: all other `dep_<VA>` call boundaries of the two
rounds (targets.json). Behavior and source-edit tests: pending.
