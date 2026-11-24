# Delphi RTTI names for ordinal and string types

This batch generates 38 bytes of length-prefixed RTTI names for `Classes.THelpContext`, `Classes.TShortCut`, `SysUtils.TFileName`, and `Windows.HWND` from the archived Delphi 7 declarations. Fresh compiler and MAP output verify each named ordinal or string type. Native published properties bind to the four records through their relocated `PPropInfo` cells.

The mixed builder restores the four names from source fields after all 38 input bytes are inverted. RTTI layout, pointer cells, and class property records are used as evidence and remain outside the credited spans.
