unit GB008E50DC_P6;
//VA 008E50DC
//SYM sub_008E50DC
//NOTE hand-written: returns the address of System.@LStrFromPWCharLen (siblings 008E50D4/008E50F4 accepted in the same form)
interface
function sub_008E50DC: Pointer;
implementation
procedure dep_0040555C(var Dest: AnsiString; Source: PWideChar; Length: Integer);
begin
end;
function sub_008E50DC: Pointer;
begin
  Result := @dep_0040555C;
end;
end.
