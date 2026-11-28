unit GB00577C40;
interface
uses Windows, Classes;
type
  TFNHookProc = function (Code: Integer; wParam, lParam: Longint): Longint stdcall;
var
  dep_00903854: Integer;
  dep_00903858: array of HWND;
  dep_0090385C: array of TNotifyEvent;
  dep_00903860: LongWord;
function dep_00577BAC(Code: Integer; wParam, lParam: Longint): Longint; stdcall;
function dep_00408BE4(H: HWND): LongBool; stdcall;
function dep_00408244: LongWord; stdcall;
function dep_00408E24(idHook: Integer; lpfn: TFNHookProc; hmod: LongWord; dwThreadId: LongWord): LongWord; stdcall;
procedure sub_00577C40(H: HWND; E: TNotifyEvent);
implementation
function dep_00577BAC(Code: Integer; wParam, lParam: Longint): Longint; stdcall; begin Result := 0; end;
function dep_00408BE4(H: HWND): LongBool; stdcall; begin Result := False; end;
function dep_00408244: LongWord; stdcall; begin Result := 0; end;
function dep_00408E24(idHook: Integer; lpfn: TFNHookProc; hmod: LongWord; dwThreadId: LongWord): LongWord; stdcall; begin Result := 0; end;
procedure sub_00577C40(H: HWND; E: TNotifyEvent);
var C: PInteger;
begin
  C := @dep_00903854;
  if dep_00408BE4(H) then begin
    if C^ = 0 then
      dep_00903860 := dep_00408E24(4, @dep_00577BAC, 0, dep_00408244);
    H := H; H := H; H := H; H := H; H := H; H := H;
    Inc(C^);
    SetLength(dep_00903858, C^);
    dep_00903858[C^ - 1] := H;
    SetLength(dep_0090385C, C^);
    dep_0090385C[C^ - 1] := E;
  end;
end;
end.
