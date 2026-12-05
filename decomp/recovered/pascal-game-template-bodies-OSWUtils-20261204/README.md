# Real unit OSWUtils for one accepted body (source revision, no byte credit)

`OSWUtils.pas` declares the index splitter SplitIndex (0x89B208, 738 B, accepted in object-graph-07 as
`C3OSWIndices.SplitIndex`) in its real unit OSWUtils. Unit evidence: the routine's local dynamic array has the
anonymous TypeInfo `.2` at 0x89B1E8 naming OSWUtils, emitted right before the routine (Delphi emits a routine's local
types before its code); IDR puts the routine and the three helpers it calls in one unit segment (_Unit90, owner
decision B1).

Anonymous TypeInfo: the implementation takes `.1`; the routine's local `array of Integer` is `.2` (native 0x89B1E8,
element Integer, unit OSWUtils), measured in the compiled image. Since `.2` is the unit's first anonymous type of the
implementation, the interface of OSWUtils declares no class or anonymous type, and the local is anonymous in the
original (the accepted layer's named `TIntArray` compiles to the same code). The body's SetLength calls and
`Indices := nil` reference `.2`; a compiled-typeinfo-tails batch then owns it.

Boundaries: the character test 0x89AF80, the token counter 0x89AFC0 and the token reader 0x89B0B8 (accepted in
object-graph-06/07, unchanged) as dep_<VA> routines of this unit, bound by name (targets.json); SysUtils'
StringReplace, Trim, StrToIntDef and IntToStr by their stock names. Eliminated dependency: the named type TIntArray of
the C3OSWIndices view for this body. Remaining: the other OSWUtils routines in their layers. Behavior and
source-edit tests: pending.
