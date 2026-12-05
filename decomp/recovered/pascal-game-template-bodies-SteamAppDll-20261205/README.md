# Steam bridge unit finalization 0x6ED138 (source revision, no byte credit)

`GB006ED138.pas` is round 87's unit with the AnsiString global declared as the initialized variable SteamAppLibName =
'steamapp.dll' (identifier not evidenced, owner decision Q-DATA9-1; the loader 0x6ECCA0, round 218, loads the library
by this name and stores the chosen name back). The unit name stays the round's stand-in (IDR `_Unit358`/`_Unit403`; the
native unit is not identified). Eliminated dependency: the `dep_008FA4E4` data stand-in.
Behavior and source-edit tests: pending.
