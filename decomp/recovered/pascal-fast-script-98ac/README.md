# Skeleton frame matrices and indexed face groups

The original GLScene Pascal layer supplies the native frame's lazy rotation
or quaternion matrix cache and its lifetime helpers. The skeleton frame owns
the cache array. The returned pointer is valid until the cache is cleared or
the frame is destroyed. Position, rotation and quaternion lists retain their
native allocation and indexing conventions.

The face group layer supplies owned face/index list construction and
destruction and the material lookup cache. Face group and selected subclass
extents match the native classes. Related borrowed mesh and list pointers keep
their original ownership and allocation types. The larger native mesh object
extents differ from this historical source and those bodies remain native.

The existing native matrix multiply and sine/cosine dispatch paths and the
native CPU selector stay in place. The scalar and matrix helper evidence
records their ABI and actual source representation. The original Pascal
matrix logic and selected cache lifetime are editable. Verify the baseline
with decomp/experiments/fast-script-98ac/verify.py through shared claim/run.
For a deliberate edit, build the mixed EXE with the procedure in
CONTRIBUTING.md and exercise the changed matrix, mesh or lifetime behavior
in an owned fixture. Those edit and runtime checks are pending.
