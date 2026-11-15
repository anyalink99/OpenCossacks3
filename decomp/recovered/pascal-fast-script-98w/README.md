# Circular terrain smoothing

TTerrainSmoothing98.Smooth visits the rounded rectangular bounds around a circular
brush and changes cells strictly inside its radius. Each cell becomes the mean of
its four orthogonal neighbors, in the original traversal and floating-point order.
The native routine updates in place: later cells can observe earlier writes.

The source inherits stage98q's actual terrain height dispatcher and reuses stage98l
neighbor and stage81 map views. All owners, grids and storage are borrowed native
instances. No object allocation, copying of owning records, source VMT installation
or ownership transfer occurs. The ABI retains four Single stack arguments; the
fourth is unused by the original body and its caller-level meaning is unresolved.

SetHeight resolves accepted source at 007551A8 without duplicate credit. Native
GetHeight 007553A0 and rounding 004A6A5C remain explicit boundaries. The getter was
deferred after its bounded two-probe attempt in stage98q; it must not be retried
without new ABI/source evidence. External compiler anchors are never installed or
credited. Restoring the getter is the next relevant dependency step; this increment
does not complete editor brush controls or terrain lifetime ownership.

Edit TerrainSmoothing98.pas and reproduce the exact baseline through shared
claim/run using `python decomp/experiments/fast-script-98w/verify.py`. The source
exposes traversal, circle test and averaging operations for maintenance. Edited
behavior, full-image editing, natural game frames and ownership-lifetime tests were
not performed in this fast-recovery batch. Parent owns aggregate main integration.
