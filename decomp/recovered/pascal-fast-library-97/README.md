# VectorLists sorting and movement97

Five complete Pascal entries /757 indexed bytes: paired integer-key quicksorts
004A9254 and004A9348 (241 each), DeleteRange004A9728/72, Exchange004A9770/121,
and Transform004A9F98/82. Both sorting bodies are distinct native intervals,
not two aliases credited for the same entry. Comparisons use signed raw32-bit
keys; the GLScene fast Single-key convention assumes nonnegative values >=1.
No changed NaN/negative-float ordering is promised.

Views are borrowed prefixes. Never allocate, copy/finalize or free them. List
Count is at+8, capacity+C, growth+10, base data+1C, stride+20, typed data+24;
paired object data is at+8. DeleteRange's length is unsigned and preserves the
native caller's valid-range contract. Exchange uses a four-byte fast path and
otherwise the native scratch-buffer service. Transform applies the retained
affine helper to each12-byte vector with the original64-byte matrix.

The five code intervals now have editable source with exact compiler/MAP/full
CFG/address replay proof. System.Move00403104, BufferItem004A9688 and affine
Transform004A4A50 stay explicit boundaries. Their implementations and VMTs are
not copied from carrier anchors. Scratch allocation, object lifetime, native
data and unused list methods remain original dependencies. Full source-only
engine independence is not claimed.

Run configured Python under the shared claim guard:
`python decomp/experiments/fast-library-97/verify.py`.
This compiles and verifies this new family only. Per the current user request,
there is no broad historical validation, CPU harness or per-module full build;
the parent aggregates one full build. Runtime and source-edit behavior remain
unverified. The source is integrated in the mixed manifest, not advertised as a
finished subsystem. Next useful step is native scratch ownership and further
list operations with new register-allocation evidence.
