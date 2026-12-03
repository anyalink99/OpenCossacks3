# XDScriptSteamAPP: the progress-function caller in a layer of its own (source revision of a source revision)

The sources of [pascal-game-template-bodies-XDScriptSteamAPP-20261202](../pascal-game-template-bodies-XDScriptSteamAPP-20261202/README.md),
unchanged (the real unit XDScriptSteamAPP with TSteamCallbacksManager, its 145 callback adapters and the two manager
routines, and the same companion units); only the library is renamed GameTemplateBodiesXDScriptSteamAPPProgress.

Only `sub_0070444C` (0x70444C, 190 B: calls the script's progress function without arguments; an exception is logged
('[Steamwrap - Error] DoProgfunc') and swallowed) is installed from this layer. Its proof profile is
d7-except-complete-multiframe-v1, and the whole-image installer replays a row of that profile only from a layer whose
rows all carry it, so it moves here from the XDScriptSteamAPP layer, which keeps `sub_00705024` (no dedicated profile).
Everything else is compiled but not installed. Source edits and runtime behavior are pending.
