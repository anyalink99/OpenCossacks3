unit InitializedGlobals3;

{ Initialized globals of the game DATA section, batch 3, described by their Pascal types.
  Each G<VA> is a writable typed constant (J+) at native VA <VA>. Its type is fixed by the
  accepted code that reads it or by the relocation table (see selection.json). AnsiString
  constants are tables of string literals whose native copies are owned source (content binding);
  pointer constants name variables of accepted units, bound by the MAP symbol at the compiled
  target of the accepted code that uses them. Names keep the VA until the declaring unit is known. }

interface

uses
  C3RegisterFilesBindings, Classes, FlatSB, FMod, MultiMon, TypInfo,
  UxTheme, VorbisDispatch;

{$J+}
const
  G008F3A48: AnsiString = 'Theme manager '#169' 2001, 2002 Mike Lischke';
  G008F3D64: AnsiString = '1234567890ABCDEFGHIJKLMNOPQRSTUVWXYZ';
  G008F4C64: AnsiString = '^$.[()|?+*\{]}';
  G008F5F50: array[0..7] of AnsiString = ('MMX0', 'MMX1', 'MMX2', 'MMX3', 'MMX4', 'MMX5', 'MMX6', 'MMX7');
  G008F5F90: array[0..7] of AnsiString = ('ES', 'CS', 'SS', 'DS', 'FS', 'GS', '-', '-');
  G008F6070: array[0..7] of AnsiString = ('MMX0', 'MMX1', 'MMX2', 'MMX3', 'MMX4', 'MMX5', 'MMX6', 'MMX7');
  G008F60B0: array[0..7] of AnsiString = ('ES', 'CS', 'SS', 'DS', 'FS', 'GS', '-', '-');
  G008F6F8C: array[0..3] of AnsiString = ('Summer', 'Autumn', 'Winter', 'Spring');
  G008F7878: array[0..11] of AnsiString =
    ('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec');
  G008F78AC: array[0..6] of AnsiString = ('Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat');
  G008F78C8: array[0..11] of AnsiString =
    ('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec');
  G008FB4A8: AnsiString = ' '#9#10#13#12;
  G008FB4AC: AnsiString = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ_';
  G008FB4B0: AnsiString = #13#10;
  G008FB4B4: AnsiString = #13#10;
  G008FB4B8: AnsiString = '^$.[()|?+*\{]}';
  G008FB968: AnsiString = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/';
  G008FB96C: AnsiString = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789''(),-./:?';
  G008FB970: AnsiString = '!"#$%&*;<=>@[]^_`{|}';
  G008FB974: AnsiString = #9#13#10' ';
  G008FBBD4: Pointer = @C3RegisterFilesBindings.V00904484;
  G008FBEB4: Pointer = @@UxTheme.IsThemeBackgroundPartiallyTransparent;
  G008FBF08: Pointer = @@UxTheme.OpenThemeData;
  G008FBF5C: Pointer = @@FMod.FSOUND_Sample_GetLength;
  G008FBFEC: Pointer = @@MultiMon.GetMonitorInfo;
  G008FC050: Pointer = @@UxTheme.GetThemeBackgroundContentRect;
  G008FC09C: Pointer = @TypInfo.DotSep;
  G008FC1F0: Pointer = @@FlatSB.FlatSB_GetScrollPos;
  G008FC2B0: Pointer = @@MultiMon.MonitorFromWindow;
  G008FC310: Pointer = @@UxTheme.DrawThemeBackground;
  G008FC348: Pointer = @@UxTheme.CloseThemeData;
  G008FC418: Pointer = @@MultiMon.EnumDisplayMonitors;
  G008FC440: Pointer = @@UxTheme.DrawThemeEdge;
  G008FC5F4: Pointer = @@UxTheme.DrawThemeParentBackground;
  G008FC640: Pointer = @@FlatSB.FlatSB_SetScrollInfo;
  G008FC678: Pointer = @VorbisDispatch.Entry_ov_read;
  G008FC6B0: Pointer = @@FMod.FSOUND_3D_SetRolloffFactor;
  G008FC788: Pointer = @@FMod.FSOUND_3D_SetDopplerFactor;
  G008FC8EC: Pointer = @@FMod.FSOUND_Sample_Load;
  G008FC99C: Pointer = @@MultiMon.MonitorFromPoint;
  G008FC9B4: Pointer = @@FMod.FSOUND_3D_SetDistanceFactor;
  G008FCA18: Pointer = @@UxTheme.DrawThemeText;
  G008FCAF4: Pointer = @@UxTheme.DrawThemeIcon;
  G008FCC28: Pointer = @@Classes.WakeMainThread;
  G008FCD04: Pointer = @@FlatSB.FlatSB_SetScrollPos;

implementation

end.
