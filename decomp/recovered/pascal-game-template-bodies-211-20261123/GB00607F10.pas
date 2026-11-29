unit GB00607F10;
interface
type
TMonFromWnd = function(H: Integer; F: Integer): Integer; stdcall;
TGetDpi = function(M: Integer; T: Integer; X, Y: PInteger): Integer; stdcall;
var
  dep_008FA2EC: Integer;
  dep_008FA300: TMonFromWnd;
  dep_008FA304: TGetDpi;
function dep_004082B4(Name: PChar): Integer; stdcall;
function dep_004082BC(M: Integer; Name: PChar): Pointer; stdcall;
function dep_0040836C(Name: PChar): Integer; stdcall;
function dep_00607E84: Boolean;
function dep_00607EC4: Integer;
function sub_00607F10(H: Integer): Integer;
implementation
function dep_004082B4(Name: PChar): Integer; stdcall; begin Result := 0; end;
function dep_004082BC(M: Integer; Name: PChar): Pointer; stdcall; begin Result := nil; end;
function dep_0040836C(Name: PChar): Integer; stdcall; begin Result := 0; end;
function dep_00607E84: Boolean; begin Result := False; end;
function dep_00607EC4: Integer; begin Result := 0; end;
function sub_00607F10(H: Integer): Integer;
var DX, DY, Mon: Integer;
begin
  try
    if not dep_00607E84 then
      Result := dep_00607EC4
    else begin
    if @dep_008FA300 = nil then
      @dep_008FA300 := dep_004082BC(dep_004082B4('user32.dll'), 'MonitorFromWindow');
    if @dep_008FA300 <> nil then Mon := dep_008FA300(H, 0)
    else Mon := 0;
    if Mon <> 0 then begin
      if dep_008FA2EC = 0 then
        try
          dep_008FA2EC := dep_0040836C('shcore.dll');
        except
          dep_008FA2EC := 0;
        end;
      if dep_008FA2EC <> 0 then begin
        if @dep_008FA304 = nil then
          @dep_008FA304 := dep_004082BC(dep_008FA2EC, 'GetDpiForMonitor');
        if (@dep_008FA304 <> nil) and (dep_008FA304(Mon, 0, @DX, @DY) = 0) then Result := DY
        else Result := 0;
      end else Result := 0;
    end else Result := 0;
    end;
  except
    Result := 0;
  end;
end;
end.
