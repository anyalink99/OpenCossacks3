# Editable terrain border policy

Five exact methods add401 indexed bytes to the main project. SetEnabled changes
the border to the maximum terrain dimension when enabling, or twice the current
step when disabling, and invokes native virtual visibility slot+38. SetStep
rebuilds the mesh only on a changed Single value. SetBorder writes border and step,
then resizes before rebuilding; RebuildNeighbors preserves the opposite order.
FillNeighbors forwards a byte tile value to four corners then four edges.

The real98l borrowed neighbor/dimension types remain authoritative. New fields
are Single Step+11C and Boolean Enabled+15C. Source virtual anchor bodies and
native leaf anchors are compiler ABI declarations, never installed or credited.
These views must not be allocated, copied or freed as native owning objects.

Sizing explicitly resolves the accepted98m0077A8F4 implementation at its installed
address, removing that binary-code dependency with zero repeated credit. Remaining
boundaries are native mesh rebuild0077AA2C, tile storage fill0059B96C, integer
maximum0043A1F4 and native visibility dispatch. Mesh/data ownership and the actual
visibility implementation remain the next source dependencies, outside this batch.

Edit the Pascal policy then reproduce strict source/MAP/CFG/replay with shared
claim/run and `python decomp/experiments/fast-script-98o/verify.py`. This validates
the exact baseline only. No full-image edited behavior, owning lifecycle or natural
rendering check was performed; the terrain subsystem remains incomplete.
