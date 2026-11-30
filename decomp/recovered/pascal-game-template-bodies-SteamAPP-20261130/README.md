# Steam callback adapters: one unit in slot order (source revision)

TSteamCallbacksManager.Create installs 145 cdecl entry points in callback-table order. This layer holds all
145 of them in one unit, XDScriptSteamAPP, in slot order. Each adapter forwards the addresses of its arguments,
as a dynamic array, to the script handler of its slot. The bodies are those of the accepted layers
game-template-bodies-SteamEvents-20261124 (126 adapters), game-template-bodies-SteamEventRecords-20261124
(18 adapters with by-value arrays or records) and slot 80 of game-template-bodies-167-20261123.

The earlier sources reached the manager through borrowed record views with `BorrowedPrefix` padding. This
source declares the real class instead: `TSteamCallbacksManager = class(TOSWCadenceAbleComponent)`, with the
fields reconstructed in wave 5 (VMT 0x6F4224, size 0x2E4). Its field types are declared in their own units:
OSWMisc, OSWCadencer, OSWVectorLists (TBaseList, TPtrList with its item array at 0x24),
OSWPersistentClasses, dsBase, OSWModLibrary and steamwraptypes. An adapter reads its handler as
`Manager.FScriptCallbacks.List^[Slot]`.

Declaring the class in this unit and the adapters in slot order also reproduces the compiler's names of
the adapters' anonymous `array of Pointer` types. The native unit numbers them `.3` to `.147`: a class
declaration takes one ordinal and the implementation section one more. The earlier split sources numbered
them from `.2`.

This is a source revision (tools/recovery_source_revision.py, v1). It installs 143 adapters again at their
identical intervals and earns no credit. Two adapters stay with their earlier layers, because a revised
layer must keep at least one row: slot 144 (SteamEvents) and slot 143 (SteamEventRecords). They are still
compiled here, so the ordinals of the unit are complete.

The manager, its methods, the script dispatcher and the runtime remain native boundaries. The source-edit
full-EXE workflow and runtime behavior are pending.
