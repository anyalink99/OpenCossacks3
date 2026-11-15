# Sampled walkable group point and area queries 106

Two Pascal bodies cover 569 indexed bytes: a sampled walkability path producing the
last permitted point, and an area query that removes Self from the result list.
The 408-byte path body supplies the native 007B5434 dependency used by installed 105.
Aggregate linking resolves that same address to this source without duplicate
credit. The path retains native step/10 offset, rounded sample count, midpoint
case for zero count, previous-cell suppression and early exit at a blocked cell.
The area query retains rectangle arithmetic order and descending list deletion.

All object views are borrowed, including world/map, context, partition and result
list. The caller owns the output vector; local vectors and integer points are
unmanaged. Partial class views cannot be allocated, copied as owners or destroyed.
Native helpers retain grid conversion, walkability, vector arithmetic, rounding,
context lookup, spatial query and list storage/cleanup. Compiler anchor bodies
are neither installed nor credited. Next dependency work should connect accepted
helpers or recover grid/list owners and their initialization without duplicating
source credit. Native data and VMT ownership remain explicit dependencies.

The installed layer is fast-engine-106. Run
`python decomp/experiments/fast-engine-106/verify.py` for a fresh exact body proof;
archives live under .local/engine106. Sampling and query logic are editable source
but intentional changes require a separate edited-image and engine validation.
The parent performs aggregate full EXE validation. No engine/edit scenario was
run here, including blocked cells, zero sample count and natural area queries.
The group/path subsystem is not declared complete.
