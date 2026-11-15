# Centered pattern tag reads and enabled writes

Two exact methods replace173 indexed bytes. Tag checks strict centered bounds,
then reads collision cell BaseTag using translated X/Y indices. Compatibility
retains the original unspecified return outside those bounds; callers must pass
strict interior coordinates. No default sentinel has been invented. SetEnabled
translates coordinates by half the pattern map dimensions and delegates its
Boolean write to the existing accepted98j764E04 implementation. No duplicate
source credit is given for that leaf.

Actual81 pattern-map/grid/collision-cell types are reused. Pattern Owner+4,
context Map+8 and Grid+14 are borrowed; the views must not be allocated/copied/freed
as native owning objects. SetEnabled keeps the original Boolean stack argument.
Source methods replace their original code; owning context/grid/cell storage and
lifetime remain native. Removing those owning-data dependencies is a separate
follow-up. The adjacent75505C tag writer remains deferred after two source probes.

Edit TerrainPatternTags98.pas and run
`python decomp/experiments/fast-script-98s/verify.py` through shared claim/run for
complete exact baseline source/MAP/CFG/replay proof. No full-image edit or natural
terrain-pattern placement was tested. The parent owns aggregate main integration
and publication; these adapters do not complete the terrain subsystem.
