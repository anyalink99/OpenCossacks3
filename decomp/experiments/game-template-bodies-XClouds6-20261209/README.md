# Source revision of XClouds3-20261207: the clouds block's published section (wave 14 CORE18)

No byte credit. The accepted row of the revision layer [game-template-bodies-XClouds3-20261207](../game-template-bodies-XClouds3-20261207/README.md)
moves unchanged into this layer (the old layer is fully retired, owner decision Q-ANONI3). The sources are the old
layer's with one change (COORDINATOR 2026-12-09): it declared TXCloudsBlock without the published section of its native
TypeInfo, so the class witness routes saw a different PropCount / PropInfo list and refused the clouds block
(class-metadata-witness-55). This layer publishes it: Visible (TOSWBaseSceneObject's public Visible with GLScene's
default True and the slot-14 writer placeholder 0x4CC3A4, now with GLScene's Boolean parameter) and the twelve field
properties Active .. RenderedClouds (all accessors fields, no method placeholder); the object fields have their real
classes, declared as type stubs in their native units (XMaterialLibraryInterface, XAir, XDateTimeManager, XColorTable).
TXCloud re-publishes Visible as its native PropInfo does.
Generator: `.local/wave13/CORE18/tools/mkrevclouds.py`. The builder and verify.py are the old ones with the names
changed. Audit (after 100%): the four type stubs (unify with the class witness declarations). Behavior and source-edit
tests: pending.
