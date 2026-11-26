unit GB0044A738;
interface
procedure sub_0044A738;
function dep_004081EC(H: Integer): LongBool; stdcall;
var
  dep_008FFFC4: Integer;
  dep_008FFFC8: Boolean;
implementation
function dep_004081EC(H: Integer): LongBool; stdcall; begin Result := False; end;
procedure sub_0044A738;
begin end;
initialization
finalization
  if dep_008FFFC8 and (dep_008FFFC4 <> 0) then dep_004081EC(dep_008FFFC4);
end.
