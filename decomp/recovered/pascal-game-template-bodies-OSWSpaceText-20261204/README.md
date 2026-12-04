# Real unit OSWSpaceText for one template body (source revision, no byte credit)

`OSWSpaceText.pas` declares the interface of the OSW fork of GLScene's GLSpaceText in its native order up to the font
entry (the enumerations TSpaceTextCharRange, TOSWTextHorzAdjust and TOSWTextVertAdjust, the text adjustment
TOSWTextAdjust, the record TFontEntry) and the font cache TFontManager (parent TList), with complete field layouts,
and implements one accepted body: TFontManager.Destroy (0x5404C8, round 94). The layout evidence (TypeInfo records,
the accepted font routines 0x5406D8/0x5410D0 and this destructor) is listed in the unit header. Names: GLScene's,
except the fork's added entry fields (Charset, Size, FListHandles; invented, they do not reach the image).

Anonymous TypeInfo: named enumerations take no number, TOSWTextAdjust takes `.1`, the entry's `glyphMetrics: array of
TGlyphMetricsFloat` is `.2` = native 0x53E8D4 (unit OSWSpaceText, element size 24, no element TypeInfo), measured in
the compiled image. The destructor's `glyphMetrics := nil` references it; a compiled-typeinfo-tails batch then owns
it.

Companion units: OSWPersistentClasses of the XCliff revision with GLScene's Count and Items properties of
TPersistentObjectList (reader FCount and the native GetItems 0x89DF30; writers the native SetCount 0x89E0F0 and
SetItems 0x89E030, placeholders); the new OSWContext declares TOSWContextHandle and TOSWVirtualHandle (GLScene 2003
fields, InstanceSizes 0xC/0x24 as native) with the DestroyHandle placeholder 0x4C0710.

Boundaries: NotifyClients, DestroyHandle, GetItems and SetItems as dep_<VA> placeholders (targets.json); TList.Get and
TList.Destroy are the stock methods. Eliminated dependencies: round 94's class views of the entry (TItem with a gap
array), of its list (TL) and the TypeInfo cell variable `dep_0053E8D0`. Remaining: TOSWSpaceText, TOSWSpaceText2D and
the unit's other routines (their rounds). Behavior and source-edit tests: pending.
