unit GB00608080;
interface
uses Windows;
type
TMonFromPt = function(Pt: TPoint; Flags: Cardinal): THandle; stdcall;
TGetDpi = function(Mon: THandle; DpiType: Integer; var DpiX, DpiY: Cardinal): HRESULT; stdcall;
function sub_00608080(P: TPoint): Integer;
function dep_004082B4(Name: PChar): HMODULE; stdcall;
function dep_004082BC(M: HMODULE; Name: PChar): Pointer; stdcall;
function dep_0040836C(Name: PChar): HMODULE; stdcall;
var
  dep_008FA2EC: HMODULE;
  dep_008FA304: TGetDpi;
  dep_008FA308: TMonFromPt;
implementation
function dep_004082B4(Name: PChar): HMODULE; stdcall; begin Result := 0; end;
function dep_004082BC(M: HMODULE; Name: PChar): Pointer; stdcall; begin Result := nil; end;
function dep_0040836C(Name: PChar): HMODULE; stdcall; begin Result := 0; end;
function sub_00608080(P: TPoint): Integer;
var X, Y: Cardinal; H: HRESULT; F: Cardinal;
begin
  try
    if not Assigned(dep_008FA308) then
      @dep_008FA308 := dep_004082BC(dep_004082B4('user32.dll'), 'MonitorFromPoint');
    if dep_008FA2EC = 0 then
      try
        dep_008FA2EC := dep_0040836C('shcore.dll');
      except
        dep_008FA2EC := 0;
      end;
    if Assigned(dep_008FA308) and (dep_008FA2EC <> 0) then
    begin
      F := 2;
      Result := dep_008FA308(P, F);
      if not Assigned(dep_008FA304) then
        @dep_008FA304 := dep_004082BC(dep_008FA2EC, 'GetDpiForMonitor');
      if Assigned(dep_008FA304) then
        H := dep_008FA304(Result, 0, X, Y)
      else
        H := -1;
      if H <> 0 then
        Result := 0
      else
        Result := X;
    end
    else
      Result := 0;
  except
    Result := 0;
  end;
end;
end.
