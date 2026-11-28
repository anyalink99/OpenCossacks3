unit GB00406398;
interface
var
  dep_008F2014: procedure (var v: TVarData);
procedure dep_00403064(E: Byte);
procedure _VarAddRef(var v: TVarData);
implementation
procedure dep_00403064(E: Byte); begin end;
procedure _VarAddRef(var v: TVarData);
begin
  if Assigned(dep_008F2014) then
    dep_008F2014(v)
  else
    dep_00403064(16);
end;
end.
