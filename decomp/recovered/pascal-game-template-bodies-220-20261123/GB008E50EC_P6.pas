unit GB008E50EC_P6;
//VA 008E50EC
//SYM sub_008E50EC
//NOTE hand-written: returns the address of Variants.@VarFromLStr (siblings 008E50D4/008E50F4 accepted in the same form)
interface
function sub_008E50EC: Pointer;
implementation
procedure dep_0041E204(var V: TVarData; const Value: AnsiString);
begin
end;
function sub_008E50EC: Pointer;
begin
  Result := @dep_0041E204;
end;
end.
