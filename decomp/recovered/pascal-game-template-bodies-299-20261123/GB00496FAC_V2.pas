unit GB00496FAC_V2;
interface
uses Windows;
var
  dep_009000C4: function(hwnd: HWnd; bool: LongBool): Boolean stdcall;   { _WINNLSEnableIME }
function Win32NLSEnableIME(hWnd: HWnd; Enable: Boolean): Boolean;
implementation
function Win32NLSEnableIME(hWnd: HWnd; Enable: Boolean): Boolean;
begin
  if Assigned(dep_009000C4) then
    Result := dep_009000C4(hWnd, Enable)
  else
    Result := False;
end;
end.
