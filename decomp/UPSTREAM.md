# Reconstruction toolchain provenance

The Rust matching, Pascal parser, type-layout and compiler-generation code,
compiler inputs, tests and upstream documentation originate from
https://github.com/pakompom/SpaceRangersHD_decomp at commit
`28766d75a4a22c6700fb60cf9e6d0c695cc5edfa`.

These components are MIT licensed; see `LICENSE`. No recovered Space Rangers
game source or reference database is included here. The files in
`toolchain/delphi/native-*.tsv` are upstream examples and must not be used to
prepare a Cossacks compiler. Cossacks initially uses the unmodified compiler.
The upstream documentation describes its completed Rangers target, not the
status of this project.

Local changes add native Windows compilation, a Cossacks program entry,
Ghidra export and target analysis. Compiler executables, DCUs, reference game
files and build caches stay in ignored local directories.

`undelphi` is a pinned dependency from https://github.com/ATRAPSLLC/undelphi,
revision `e06e0aa3e32d2ef8f650b3bf55b8a74e333da41a` (Apache-2.0). It supplies
the metadata parser used by `decomp metadata`. Its license and notice remain
with its Cargo dependency checkout; its code is not copied into this project.

Related GLScene code was inspected in a local ignored checkout of
https://github.com/cutec-chris/GLScene at commit
`9f4613144017cf2df2aaa6884adde2b948afccae` (`Source/base/xcollection.pas`,
`Source/glscene.pas`, `Source/base/geometrybb.pas`,
`Source/base/glvectorgeometry.pas`, `Source/base/glpersistentclasses.pas`).
Names and collection/scene/vector/persistence patterns are useful clues,
not proof of the game's exact revision. The inspected code differs from the
game in parent classes, layouts and nil handling. The initial recovery did not
vendor whole GLScene units: reconstructed Pascal and per-instruction assembly implementations are
checked against game bytes, including reference operands and constant contents.
The geometry source records semantic names where exact original spellings or
unit ownership are not proved. The native 3DNow instruction path is preserved
along with the x87 fallback; DB directives encode individual instructions that
Delphi 7 cannot spell, not copies of game sections or hard-coded native calls.
For OSWPersistentClasses, original VMT slots require virtual rather than the
upstream dynamic methods. The native interface table proves an implicit pointer
at offset 4 (not an invented instance field), no GUID and five method adapters;
reconstructed source and generated interface ABI are compared separately. Stock
TStringStream is imported from the D7 DCU after a link-time probe establishes
its native class layout identity; this does not recover its RTL source.

The authorized GLScene math batch of 25 October additionally preserves historical
0.9.1 Geometry/VectorTypes and 1.0.0.0714 VectorGeometry/VectorTypes as hash-pinned
compiler carriers under `recovered/pascal-glscene-math`. Original upstream notices
remain in those files. Only the forty independently proved Pascal-only roots in
the installation whitelist are counted/installed; other functions, inline ASM
and initialization are not recovered source credit. One documented `{$C-}`
carrier directive removes path-dependent assertion metadata from uninstalled
helpers; no selected routine contains Assert. See the module guide and
`experiments/glscene-math-batch-20261025/carrier-adapters.json` for exact source
hashes, boundary contracts and limits. This does not identify the game's exact
GLScene revision or install an upstream renderer.
# NASM for mixed builds

`mixed setup` uses the official portable NASM 3.01:
https://www.nasm.us/pub/nasm/releasebuilds/3.01/win64/nasm-3.01-win64.zip

Pinned SHA-256 of the downloaded archive:
`e0ba5157007abc7b1a65118a96657a961ddf55f7e3f632ee035366dfce039ca4`.
The binaries and bundled LICENSE remain in the ignored `.local/toolchains/nasm` directory.
The generator `toolchain/c3/fixed_image.py` was written in this project; sources from
DDisasm, GTIRB, petool, pcrecomp, and rev.ng were not imported into it. They were
researched as alternatives. The first implemented path uses the already
verified native index and preserves addresses without requiring Linux/WSL.

The subsequent authorized 127-candidate GLScene stage vendors source-pinned
0.9.1, SVN 2003-12-31 / 2004-06-30, and 1.0.0.0714 dependency carriers under
recovered/pascal-glscene-scene. Original notices are retained. Only 93 explicitly
proved Pascal bodies are installed/credited. See module API/ownership contract,
experiments/glscene-scene-batch-20261025/selection.json and archived upstream
download/hash manifests. Flat includes and uninstalled C- assertion metadata are
documented adaptations. GetMappingTCoordinates uses YHmgVector rather than the
historical XHmgVector; the complete native vector and caller bytes prove it.
The native fork is named OSW in RTTI; no exact upstream revision is asserted.

The subsequent lifecycle stage preserves four separate source-pinned historical
carriers under recovered/pascal-glscene-lifecycle with their original notices.
All 22 new full Pascal methods are whitelisted; separate native ABI callback
views, RTL/writer identities and retained OpenGL loader code earn no source credit
and are never installed. The inherited C-/include and T-coordinate adaptations
remain recorded. One unexecuted export retains ReadExtensions solely for its
named loader/import proof. NativeCallbacks.pas is a new borrowed ABI view of the
modified OSW callback layout/dispatch, not a whole native owning class definition.

The first bounded GLScene data batch reuses existing pinned dependency trees
without source duplication. common/PersistentClasses.pas preserves the original
2003 source notices and changes only eleven dynamic declarations to virtual,
matching native ordinary VMT ordering. NativeDataLists.pas is a small new borrowed
Matrix/Pointer class view with three recovered methods; constructor/SetCapacity
patterns follow the existing MPL-1.1 VectorLists source. Only the explicit 38
whole-body whitelist earns source credit. Neither whole units, class descriptors,
callbacks nor helper identities are installed or credited by this batch. Source
origins/hashes and the isolated ABI adaptation are recorded in the data experiment.

The save/replay batch is new Pascal reconstructed from the pinned native image,
not an imported upstream library. Its 60-entry whitelist includes package IO,
RecordCustom and profile API, path construction and two container operations.
Borrowed native prefixes and compiler-only call facades retain the original
native allocators, object lifetime, callbacks, reader/string implementations,
compression and remaining serializers. Facade bodies, class descriptors,
fixture objects and separately verified stock RTL identities are not installed
or credited. Full proofs and the six deferred candidates are recorded in
experiments/save-replay-01; generated compiler outputs remain local.

The second map/replay increment is also new Pascal reconstructed from the pinned
image. Its eleven-body whitelist restores five deferred roots and six directly
used dependencies. The native LowerCase variant is recovered source, not a stock
DCU identity. Two independent pointer cursors preserve its original D7 stack
storage. TagObject's repeated context expressions preserve native register
allocation and its unassigned result on game/player branches. All native class
VMTs, facades, message/lookup callbacks and remaining child serializers stay
retained. Only equal read-only tag bytes are bound to the checked native immortal
AnsiString literal. No imported library source or old frozen proof was changed.
See experiments/save-replay-02 and recovered/pascal-map-io for ownership and scope.
