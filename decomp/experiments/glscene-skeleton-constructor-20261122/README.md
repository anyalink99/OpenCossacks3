# TSkeleton Constructor

104 indexed bytes of `GLVectorFileObjects.TSkeleton.Create` from GLScene source have been integrated into the main project. The method instantiates three skeleton-owned lists and stores their pointers; cleanup is handled by the existing destructor.

For each list, fresh compilation binds the type and `CreateOwned` call to the native metaclass and the full native constructor range. The native constructors allocate objects via their VMTs and store the owner at offset 28, whereas in the compiler carrier that field sits at offset 24; the caller simply passes the owner pointer and does not access that field directly. `TPersistentObject.Create` is confirmed as an already installed dependency. Fresh verification records MAP source lines, VMT, ABI, full CFG, relocations, and exact replay of the entire `TSkeleton` constructor.

`python decomp/experiments/glscene-skeleton-constructor-20261122/verify.py` reproduces verification. For edits, use [GLVectorFileObjects.pas](../../recovered/pascal-fast-script-98ac/GLVectorFileObjects.pas). After refreshing the proof, run `python decomp/decomp.py mixed build`, then test skeleton creation and destruction of bone, frame, and collider lists. Trial editing through the full EXE and in-game execution remain pending.
