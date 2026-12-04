# Real unit OSWScreen with ReadVideoModes and LowResModes (source revision, no byte credit)

`OSWScreen.pas` is the OSWScreen revision's unit (game-template-bodies-OSWScreen-20261202: TryToAddToList and the
finalization, unchanged) plus GLScene's `ReadVideoModes` (0x57A700, round 173) and the GLScene declarations it reads:
`TLowResMode`, `NumberLowResModes = 15`, `MaxVideoModes = $400` and the typed constant `LowResModes` (native DATA
0x8F7024, 75 bytes, directly after vNumberVideoModes/vCurrentVideoMode as in the game). The names are GLScene's
(GLScreen.pas); the loop bound `NumberLowResModes - 1` is GLScene's (round 173 wrote `J < 14`).

Boundaries kept as round 173's `dep_<VA>` stubs: GetDC, GetDeviceCaps, ReleaseDC, EnumDisplaySettingsA (import thunks),
the Forms.Screen cell and its Width/Height getters; RestoreDefaultMode and ChangeDisplaySettingsA as in the OSWScreen
revision. Eliminated dependency: round 173's stand-ins `dep_008F701C`, `dep_008F7024`, `dep_00903874`, `dep_0057A5A4`
(now vNumberVideoModes, LowResModes, vVideoModes, TryToAddToList). Behavior and source-edit tests: pending.
