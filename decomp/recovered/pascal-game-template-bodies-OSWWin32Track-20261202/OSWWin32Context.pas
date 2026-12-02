unit OSWWin32Context;
{$A4}
{ Source revision of GB00577CD4 (game-template-bodies-185-20261123): the window untracking routine 0x577CD4 (GLScene's
  GLWin32Context.UnTrackWindow) in the real unit OSWWin32Context. The unit's first class TOSWWin32Context (VMT
  0x577AD4, size 0x68, parent TOSWContext) is the OSWWin32Context revision's declaration (game-template-bodies-
  OSWWin32Context-20261202, unchanged, without its three methods), so the class is `.1` and its three attribute arrays
  `.2`..`.4`. The window tracking globals are GLScene's implementation-section variables (vTrackingCount,
  vTrackedHwnd, vTrackedEvents, vTrackingHook: the native cells 0x903854..0x903860). Entering the implementation
  section takes one anonymous ordinal (ANONA, wave 11: measured with DCC32), so the two dynamic arrays are `.6` (array
  of HWND, 0x577B5C) and `.7` (array of TNotifyEvent, 0x577B84), unit OSWWin32Context: the records ANONU2 left
  blocked for want of a `.5`.
  The Windows imports the routine calls (IsWindow, UnhookWindowsHookEx: thunks 0x408BE4, 0x408E8C) stay the round's
  `dep_<VA>` boundaries. }

interface

uses
  Windows, Classes, OSWContext;

type
  TOSWWin32Context = class(TOSWContext)
  public
    F44: Integer;                                        { 44 layout-only (V5) }
    FRC: HGLRC;                                          { 48 }
    FDC: HDC;                                            { 4C }
    FShareContext: TOSWWin32Context;                     { 50 }
    FHPBuffer: Integer;                                  { 54 }
    FiAttribs: array of Integer;                         { 58 }
    FfAttribs: array of Single;                          { 5C }
    FPAttribs: array of Integer;                         { 60 }
    F64: Boolean;                                        { 64 }
  end;

procedure UnTrackWindow(h: HWND);

function dep_00408BE4(H: HWND): LongBool; stdcall;      { IsWindow }
function dep_00408E8C(H: Cardinal): LongBool; stdcall;  { UnhookWindowsHookEx }

implementation

var
  vTrackingCount: Integer;
  vTrackedHwnd: array of HWND;
  vTrackedEvents: array of TNotifyEvent;
  vTrackingHook: Cardinal;

function dep_00408BE4(H: HWND): LongBool; stdcall; begin Result := False; end;
function dep_00408E8C(H: Cardinal): LongBool; stdcall; begin Result := False; end;

procedure UnTrackWindow(h: HWND);
var
  i, j: Integer;
begin
  if dep_00408BE4(h) and (vTrackingCount <> 0) then
  begin
    j := 0;
    for i := 0 to vTrackingCount - 1 do
      if h <> vTrackedHwnd[i] then
      begin
        vTrackedHwnd[j] := vTrackedHwnd[i];
        vTrackedEvents[j] := vTrackedEvents[i];
        Inc(j);
      end;
    Dec(vTrackingCount);
    SetLength(vTrackedHwnd, vTrackingCount);
    SetLength(vTrackedEvents, vTrackingCount);
    if vTrackingCount = 0 then
      dep_00408E8C(vTrackingHook);
  end;
end;

end.
