# Group central position and path API 105

Five editable Pascal methods average member positions, set a central transform
with the world timestamp, query a direct path and compute/apply directions toward
another group. Exact source coverage is 482 indexed bytes. The turn-position
method keeps the original value-copy vector argument and returns an unmanaged
vector through the native hidden-result ABI.

All group/actor/transform/world class views are borrowed and must not be allocated,
copied as owners or destroyed. Locals are unmanaged vectors. ZeroVector binds the
native pointer cell 008FC308; WorldSlot binds cell008FC414, whose value points to
the borrowed world-object slot. Its +E0 Double clock is copied to group+110.
The initialized nil compiler globals are symbol anchors only; their storage and
initialization are not installed or credited. This explicitly preserves current
native data dependencies rather than pretending the source owns them.

Native count, central refresh, path/turn calculations, normalization/subtraction,
scaling and direction application remain named targets. Compiler anchor bodies
are uninstalled and uncredited. Next dependency work should recover or connect
these helpers and replace native zero-vector/world ownership with validated source
initialization. Existing accepted helper addresses resolve in the aggregate
image without duplicate coverage credit.

The installed layer is fast-engine-105. Reproduce a fresh exact source proof with
`python decomp/experiments/fast-engine-105/verify.py`; archives live under
.local/engine105. Source rules are editable but intentional changes require a
separate edited-image and engine behavior validation. The parent handles the
aggregate full EXE baseline. No edit or game behavior has been verified here;
natural movement, path rejection and timestamps remain pending. Deferred central
direction/combined transform/track notification functions are excluded.
