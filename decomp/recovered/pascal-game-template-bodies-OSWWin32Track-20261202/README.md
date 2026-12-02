# Real unit OSWWin32Context for the window untracking routine (source revision, no byte credit)

`OSWWin32Context.pas` repeats the OSWWin32Context revision's declaration of the unit's first class TOSWWin32Context
(game-template-bodies-OSWWin32Context-20261202: VMT 0x577AD4, size 0x68, parent TOSWContext, V5 for its dword at 0x44;
without the three attribute routines that revision implements) and adds GLScene's window tracking variables of the
implementation section (vTrackingCount, vTrackedHwnd, vTrackedEvents, vTrackingHook at the native cells 0x903854..
0x903860), and implements one accepted body: UnTrackWindow (0x577CD4, round 185). `OSWContext.pas` is that
revision's declaration of the parent class, copied unchanged.

Anonymous TypeInfo: one number per class declaration and per dynamic array, and one for entering the implementation
section (ANONA's measurement, wave 11; confirmed by this layer's compile): TOSWWin32Context `.1`, its arrays
`.2`..`.4`, the implementation section `.5`, vTrackedHwnd `.6` (0x577B5C, array of HWND) and vTrackedEvents `.7`
(0x577B84, array of TNotifyEvent), unit OSWWin32Context.

Remaining boundaries: the Windows imports IsWindow and UnhookWindowsHookEx (thunks 0x408BE4, 0x408E8C) as the round's
`dep_<VA>` functions. Eliminated dependency: the round's view unit GB00577CD4 (the globals as dep_ variables). Not
revised: TrackWindow (0x577C40, round 185), whose accepted text uses six `H := H` statements; the hook procedure.
Behavior and source-edit tests: pending.
