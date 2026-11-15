# Editable object selection access and area policy

Six exact methods replace 447 indexed bytes. Item checks its index and returns nil
outside the selected list. Contains tests membership; RemoveAll repeatedly invokes
the native virtual removal callback; Clear invokes the native virtual clear slot.
Spatial delegates to the owner's established spatial accessor. SelectArea queries
a point or rectangle, negates Y coordinates, expands a degenerate rectangle edge
by 0.1, then either replaces the selection or toggles membership for each result.

Stage 81 world/spatial/list types are reused. Manager Owner+4, Selected+8 and
Results+C are borrowed native instances. Add/Remove/Clear dispatch slots +4/+8/+C
and list Clear slot +48 retain their actual VMTs. Empty compiler anchors are never
installed or credited. Do not allocate, copy or free these views as native owners.

Count 0075E0F4, list Item 0089DF30, owner Spatial 00710238 and rectangle query
00822F50 explicitly resolve existing accepted source bodies at installed addresses,
with zero repeated credit. Native list IndexOf 0089DF38, point query 008233F4,
virtual selection callbacks and owning object/list lifetime remain external.
Recovering these callbacks and point query is the next dependency step; this batch
only replaces the listed complete methods and does not complete editor selection.

Edit ObjectSelection98.pas and reproduce exact baseline source/MAP/full-CFG/replay
through shared claim/run with
`python decomp/experiments/fast-script-98t/verify.py`. No edited full-image behavior,
interactive editor selection, natural game frames or object-lifetime test was run.
The parent owns aggregate main integration and publication.
