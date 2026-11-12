# Heightfield sector cache

Editable reverse-loop invalidation, conditional cache rebuilding, and sector
release for the native TXHeightField cache. Data and sector views are borrowed
prefixes (12/104 and 40/48 bytes); heightfield is a borrowed 364/420-byte prefix.
Do not Create, Free, copy, finalize, or size allocations using these view classes.
Rebuild/ReleaseCache require an actual native owning TXHeightField with its
original sector ownership. The named sector constructor remains native at
00818738: its source stub is never installed. Dynamic-array helpers and TObject
Free also remain native. No owning allocator is replaced with a prefix allocator.

Invalidate marks all live sectors dirty, clears signed 16-bit heights to -2 and
the corresponding four signed 8-bit marks to -1, and sets CacheDirty. It assumes
the original native dimensions and row capacities; it does not add bounds checks.
This mutation path has guarded mapped-CPU behavior evidence, including
a source sentinel edit. The fixture also executes empty-cache release and the
no-rebuild branch. Rebuild/release have complete byte/ABI evidence but their
native allocation and destruction paths still require engine-level validation.
See decomp/experiments/heightfield-cache-93 for complete proofs and commands.

Retained original dependencies: array RTTI, native TXHeightFieldSector VMT and
constructor, System dynamic-array helpers and TObject.Free. Source-generated
data/VMTs are not installed. The next independence step is to restore the sector
owning48-byte type and constructor/destructor, then test allocation/release with
an actual engine-owned cache. Geometry generation and rendered frames remain
separate work.
