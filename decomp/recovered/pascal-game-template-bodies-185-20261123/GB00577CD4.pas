unit GB00577CD4;
interface
uses Windows, Classes;
var
  dep_00903854: Integer;
  dep_00903858: array of HWND;
  dep_0090385C: array of TNotifyEvent;
  dep_00903860: Cardinal;
procedure F(H: HWND);
implementation
function dep_00408BE4(H: HWND): LongBool; stdcall; begin Result := False; end;
function dep_00408E8C(H: Cardinal): LongBool; stdcall; begin Result := False; end;
procedure F(H: HWND);
var
  I, J: Integer;
begin
  if dep_00408BE4(H) and (dep_00903854 <> 0) then
  begin
    J := 0;
    for I := 0 to dep_00903854 - 1 do
      if H <> dep_00903858[I] then
      begin
        dep_00903858[J] := dep_00903858[I];
        dep_0090385C[J] := dep_0090385C[I];
        Inc(J);
      end;
    Dec(dep_00903854);
    SetLength(dep_00903858, dep_00903854);
    SetLength(dep_0090385C, dep_00903854);
    if dep_00903854 = 0 then
      dep_00408E8C(dep_00903860);
  end;
end;
end.