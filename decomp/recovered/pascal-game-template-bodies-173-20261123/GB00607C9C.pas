unit GB00607C9C;
interface
type
TF = function(V: Integer): Integer; stdcall;
var
  dep_008FA2EC: Cardinal;
  dep_008FA2F0: Integer;
  dep_008FA2F8: TF;
function dep_004082BC(H: Cardinal; N: PChar): Pointer; stdcall;
function sub_00607C9C: Boolean;
implementation
function dep_004082BC(H: Cardinal; N: PChar): Pointer; stdcall; begin Result := nil; end;
function sub_00607C9C: Boolean;
var R: Integer;
begin
  Result := False;
  if @dep_008FA2F8 = nil then
    @dep_008FA2F8 := dep_004082BC(dep_008FA2EC, 'SetProcessDpiAwareness');
  if (@dep_008FA2F8 <> nil) and (dep_008FA2F0 >= 0) then begin
    R := dep_008FA2F8(dep_008FA2F0);
    if (R <> 0) and (R <> Integer($80070005)) then
      Result := False
    else
      Result := True;
  end;
end;
end.
