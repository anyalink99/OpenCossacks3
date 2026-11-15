# FOW horizontal and vertical strength propagation

Two exact Pascal methods replace 612 indexed bytes in the already recovered
FOW scheduler. They inherit the actual borrowed TFowGrid98 and TLosCell98 types
from98e, which receive no second credit. Reproduce source/MAP/full-CFG/replay proof
with `python decomp/experiments/fast-script-98f/verify.py` through shared claim/run.

Each axis propagates the stronger neighboring cell in both traversal directions,
copies its source index, computes integer squared grid distance, takes a square
root narrowed to Single, invokes original rounding, subtracts from source strength
and clamps to zero. Signed div/mod, integer overflow behavior and the retained
Single rounding boundary are preserved exactly. Calls from recovered UpdateAll
and UpdateStep now reach source-proved bodies at their original native addresses.

Grid and cell storage stays borrowed and native-owned. These bodies allocate or
free nothing. They require the same valid grid indices, dimensions and source
indices as the original methods; no extra guards are added. Native rounding004A6A5C
and integer maximum004A6D18 remain explicit uninstalled anchors. Native grid resize,
source collection, vertical source-spread initialization, ownership and reference
lists remain the next dependencies. No source class/VMT is installed.

Behavioral FOW images, full-image source edits and native lifecycle tests remain
pending in this increment. Proof flags are false; the parent integrates the
aggregate EXE. This improves editable FOW behavior but does not complete the
subsystem or remove its remaining original-image dependencies.
