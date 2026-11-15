# Actor track indices and segment time 103

The installed fast-engine-103 layer supplies next-index calculation, node lookup
by Integer identifier, selection of a segment by time and clamping of track time.
Four Pascal methods cover 536 indexed bytes with complete exact body proofs. The
mode switch preserves forward, wrapped forward, wrapped reverse and unchanged
index behavior. Node lookup preserves the native Integer -> Single -> round
conversion. Segment selection scans backwards and falls back to the first item;
current segment time updates only inside its half-open interval.

Class, list and node views are borrowed. They cannot be allocated, copied as
owning objects or destroyed. Borrowed managed string fields exist in the larger
partial track view but are never modified by these installed bodies. Native
boundaries include mode/bound queries, collection access, round conversion and
segment access; their compiler-only anchors receive no credit and are not
installed. Native allocation, storage, object initialization and VMTs remain.
Next dependency work should connect accepted helper APIs or recover these owners,
without duplicate source credit. Deferred SetIndex is excluded.

Use `python decomp/experiments/fast-engine-103/verify.py` for a fresh exact proof;
archives live under .local/engine103. Pascal source can be edited for index rules
or time policies, but changed behavior needs a separate edited full-image/engine
validation, since the exact baseline intentionally rejects it. No behavior or
source-edit demonstration is claimed. Parent integration supplies the aggregate
full EXE baseline; natural actor movement and completion behavior remain pending.
