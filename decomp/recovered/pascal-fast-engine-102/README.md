# Group formation corners 102

Four editable Pascal methods compute front/back and left/right corners of the
native group formation: 836 indexed bytes. They normalize the direct direction,
rotate a side vector by +/-Pi/2, derive signed formation half-extents, apply group
spacing and combine vector offsets with the direct position. Integer reads and
floating evaluation retain native ordering and intermediate Single rounding.
Names describe their geometric roles in the caller; they do not imply a complete
formation subsystem or validated rendered output.

All class views are borrowed partial layouts. They must not be allocated,
destroyed or copied as owning objects. Stack vector3 values are unmanaged and
source-owned. The group/formation storage, VMT and initialization remain native.
Five explicit vector helpers remain native boundaries in targets.json; their
compiler anchors are excluded from installed functions and receive no credit.
Next dependency work should connect accepted helper implementations or recover
their source and native data/initialization contract without duplicate credit.

The installed layer is fast-engine-102. Run
`python decomp/experiments/fast-engine-102/verify.py` to compile fresh and check
complete native/MAP/CFG/replay proof and source pins. Archives preserve the probe,
DLL, MAP and diagnostics under .local/engine102. The parent performs aggregate
full EXE validation. No engine, rendered, or source-edit behavior was tested here.
Spacing and corner expressions are editable Pascal; intentional changed behavior
will fail the exact baseline verifier and needs separate edited-image behavior
validation. The two deferred column-center methods are not part of this layer.
