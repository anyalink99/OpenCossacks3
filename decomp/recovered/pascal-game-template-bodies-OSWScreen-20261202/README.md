# Real unit OSWScreen for two template bodies (source revision, no byte credit)

`OSWScreen.pas` declares GLScene's TVideoMode (TypeInfo 0x57A478; packed, size 10) and the unit's video mode
variables (vNumberVideoModes and vCurrentVideoMode, initialized DATA 0x8F701C/0x8F7020; vVideoModes, BSS 0x903874) in
the implementation section, and implements two accepted bodies: TryToAddToList (0x57A5A4, round 76) and the unit's
finalization (0x57A9A8, round 143). The unit declares no class: its part of IDR segment _Unit230 has no VMT (the
segment's TOSWSceneViewer belongs to the viewer unit).

Anonymous TypeInfo: entering the implementation section takes one ordinal (ANONA's measurement, wave 11), so
vVideoModes' type is `.2` (0x57A498, unit OSWScreen); ANONU's blocker (a traceless TOSWDisplayOptions as `.1`) is not
needed. Both bodies are required: with the finalization alone the variable is smart-linked away and the compiled
finalization lacks its DynArrayClear (measured).

Remaining boundaries: RestoreDefaultMode (0x57A958, round 162) and ChangeDisplaySettingsA (import thunk 0x4087E4) as
the rounds' `dep_<VA>` routines. Eliminated dependencies: the rounds' views (pointer-to-array view of the list,
record views of TDevMode) for these bodies; TryToAddToList now uses Windows.TDevMode and SysUtils.Format. Remaining:
ReadVideoModes (round 173) and the other routines stay in their rounds. Behavior and source-edit tests: pending.
