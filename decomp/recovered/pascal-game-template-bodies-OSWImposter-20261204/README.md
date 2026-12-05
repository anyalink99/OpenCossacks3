# Real unit OSWImposter for one accepted body (source revision, no byte credit)

`OSWImposter.pas` is the real unit OSWImposter (the OSW fork of GLScene's GLImposter) with its declarations in their
native order up to the coronas: the option enumeration and set, TImposter and TOSWImposterBuilder as type stubs, the
corona TOSWStaticImposterBuilderCorona (VMT 0x55C0E4, size 0x18: GLScene's three fields), GLScene's
TCoronaTangentLookup record and the coronas TOSWStaticImposterBuilderCoronas (VMT 0x55C218, size 0x20: the lookup array
at 0x1C). It implements one accepted body: GLScene's PrepareCoronaTangentLookup 0x55E79C (previously the stock
GLImposter body on the borrowed view TCoronaLookupView), with the last upper bound set to 1e30 as the native
instruction does (as the accepted view had it).

Anonymous TypeInfo: one number per class declaration: TImposter `.1`, TOSWImposterBuilder `.2`, the corona `.3`, the
coronas `.4`, then the coronas' `array of TCoronaTangentLookup` `.5` = native 0x55C1AC (unit OSWImposter, element size
12), measured in the compiled image. The routine's SetLength references `.5`; a compiled-typeinfo-tails batch then owns
it.

Companion units: OSWMisc and OSWVectorTypes (the XCliff revision's, unchanged; TOSWUpdateAbleComponent) and a new
OSWGeometry with GLScene's typed constant cPIdiv180 and the Tan placeholder 0x4A6914. The harness DPR takes the
protected method's address through a local descendant class (GLScene declares the method protected).

Boundaries: the item reader 0x55E6AC and Tan 0x4A6914 as dep_<VA> placeholders, cPIdiv180 bound through its
imported-data cell (typed-const-cell-v1, Q-ANONJ-1). Eliminated dependencies: the borrowed view TCoronaLookupView and
the stock GLScene unit GLImposter/VectorGeometry for this row. Remaining: the unit's other declarations and routines,
the members of the stub classes and the corona's published properties. Behavior and source-edit tests: pending.
