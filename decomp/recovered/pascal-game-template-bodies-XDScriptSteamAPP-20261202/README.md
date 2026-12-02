# XDScriptSteamAPP: callback adapters and two manager routines (source revision)

The unit of [pascal-game-template-bodies-SteamAPP-20261130](../pascal-game-template-bodies-SteamAPP-20261130/README.md)
(the real TSteamCallbacksManager, VMT 0x6F4224, size 0x2E4, and its 145 cdecl callback adapters in slot order), followed
by two routines of the manager in native order:

* `sub_0070444C` (0x70444C, 190 B, from round 270): calls the script's progress function without arguments; an
  exception is logged ('[Steamwrap - Error] DoProgfunc') and swallowed;
* `sub_00705024` (0x705024, 712 B, from round 277): publishes a mod to the Steam Workshop (item update with title,
  description, visibility, content folder, preview file, tags and change note).

Only these two routines are installed from this layer; the adapters stay with the SteamAPP layer (and slots 143/144
with their earlier layers). They are compiled here so that the unit's anonymous types keep their native numbers: the
class `.1`, the implementation section `.2`, the adapters' argument arrays `.3`..`.147`, then the two routines' local
dynamic arrays `.148` (`array of Pointer`) and `.149` (`array of PChar`).

Companion units as in the SteamAPP layer (OSWMisc, OSWCadencer, OSWVectorLists, OSWPersistentClasses, dsBase,
steamwraptypes); OSWModLibrary additionally declares TOSWModDat (size 0x60) and TOSWModLib (size 0x20) with their
field layouts; GC00705024_CL2 holds the steam_api procedure variables (native data cells 0x904A3C..0x904C78).
Native boundaries: dep_007059F0 (XDMScript script call), dep_008CEBEC (debug log), TOSWModLib.dep_00892FA4 (Save),
dep_00892740 (relative-path test). Source edits and runtime behavior are pending.
