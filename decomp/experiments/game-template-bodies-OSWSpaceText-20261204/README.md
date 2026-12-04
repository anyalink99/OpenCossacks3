# Source revision: TFontManager.Destroy in its real unit OSWSpaceText

No byte credit. The accepted row 0x5404C8 (round 94, 272 B, `GB005404C8.TX.Destroy`) moves into one revision layer
whose unit is the real OSWSpaceText with TOSWTextAdjust, TFontEntry and TFontManager (see
[the unit README](../../recovered/pascal-game-template-bodies-OSWSpaceText-20261204/README.md)). The builder is round
315's (as in the XCliff revision) with the names changed; verify.py is the XCliff revision's verifier with COUNT/BYTES
1/272.

Purpose: the revision's compile emits the unit's anonymous dynamic-array TypeInfo `.2` (0x53E8D4, `array of
TGlyphMetricsFloat`, the font entry's glyph metrics) with the native name and unit; the destructor's `glyphMetrics :=
nil` (_DynArrayClear) references it. A compiled-typeinfo-tails batch then owns it.

Bindings (targets.json): NotifyClients 0x5411A4 (TFontManager), DestroyHandle 0x4C0710 (OSWContext's
TOSWContextHandle), GetItems 0x89DF30 and SetItems 0x89E030 (OSWPersistentClasses' TPersistentObjectList), as
dep_<VA> placeholders; TList.Get/TList.Destroy and the System helpers by name.

Owner decisions used: V1 (companion units; dep_<VA> placeholders bound to native bodies), B2 (TOSWContext typed with
its nearest declarable ancestor), B3 (GLScene names in the OSW fork), invented names of the fork's additional entry
fields. Behavior and source-edit tests: pending.
