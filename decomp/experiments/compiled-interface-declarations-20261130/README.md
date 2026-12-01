# Interface TypeInfo from a fresh compile of declaration units

compiled-typeinfo-tails-20261130 owns interface TypeInfo (tkInterface) only for interfaces declared in an installed
layer. This family covers interfaces that no installed layer declares, by compiling a small declaration group with
the pinned Delphi 7 DCC32 and library and modelling the records with the accepted `describe.model` of
compiled-typeinfo-tails-20261130 (same roles, distances and widths in both images; values from the compile; the
parent reference resolved by a unique-name placement).

## Group ([spec.json](spec.json), [interfaces.py](interfaces.py))

| Unit | Provenance | Interfaces |
| --- | --- | --- |
| [declarations/DirectShow9.pas](declarations/DirectShow9.pas) | `declared`, pinned by [declarations.json](declarations.json) | IFilterGraph, IGraphBuilder, IMediaControl, IMediaPosition, IBasicVideo, IVideoWindow |
| Delphi 7 `Source/Rtl/Win/ShlObj.pas` | `upstream` (Delphi 7 reference manifest) | IShellFolder, IAutoComplete |
| Delphi 7 `Source/Rtl/Common/Classes.pas` | `upstream` | IDesignerNotify |
| Delphi 7 `Source/Rtl/Common/HelpIntfs.pas` | `upstream` (candidate) | none at HEAD d80890d93: the help manager interfaces are already owned there |

discover.py lists the candidate units in `UPSTREAM`; a unit enters spec.json only when it declares a target
(an interface with unowned bytes). At the older base edd9282b0 the same group also took six HelpIntfs interfaces
and Classes.IStringsAdapter (673 B on that inventory); at HEAD d80890d93 they are owned by other families.

DirectShow9 is the game's unit name (IntfUnit of the native TypeInfo; the DSPack-era DirectShow translation). The
declaration unit transcribes the DirectShow SDK definitions (strmif.idl, control.odl): names, IIDs, parents and
the method lists in vtable order, with the types those methods need (IPin, IBaseFilter, IMediaFilter,
IReferenceClock, the enumerators, TAMMediaType, TPinInfo, TFilterInfo). The image has no method RTTI for these
interfaces (count word only, RTTI count $FFFF); parameter spelling is the SDK's and is not evidenced by the image.
The upstream units are compiled from the official source because the witness links no library DCU that depends on
them (Classes is recompiled together with every unit of the witness that uses it); their own DCUs are not used.

The generated [witness/InterfaceWitness.dpr](witness/InterfaceWitness.dpr) only takes `TypeInfo(Unit.IName)`.

## Pairing and selection ([discover.py](discover.py))

An interface is paired when its name is the only tkInterface TypeInfo of that name in the native CODE section and in
the compiled image, it is declared (`IName = interface`) in a unit of the group, and both IntfUnit names equal that
unit. A field is selected when its bytes are unowned in the inventory, inside one opaque read of the current mixed
assembly, and its encoded model equals the native bytes (none differs). Not covered: System IInterface/IDispatch
(System is not recompiled), Forms/Controls interfaces (IDesignerHook, IOleForm, IDockManager: their DCU dependants
would not link), IChangeNotifier, IWideStringsAdapter, ISynEditBufferPlugin (game/TNT/SynEdit layers), IDSDebugger
(installed under another unit name).

## Verification ([verify.py](verify.py))

Pins (inputs-sha256.json), a fresh compile with provenance re-checks, re-derivation of every row and placement,
native values, and the accepted editor-type-declarations replay (chunk prefix
`compiled_interface_declarations_30/`). Editing a declaration unit is refused until declarations.json records it;
an edit that changes an IID or the method count changes exactly that field and is then refused by the native check.
Full EXE, runtime and source-edit stages are pending.
