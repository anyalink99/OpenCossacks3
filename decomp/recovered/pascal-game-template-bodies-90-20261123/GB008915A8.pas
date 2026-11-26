unit GB008915A8;
interface
type TR = record A, B, C, D: Integer; end;
procedure dep_0089152C(var R: TR);
function sub_008915A8: Integer;
implementation
procedure dep_0089152C(var R: TR); begin end;
function sub_008915A8: Integer;
var R: TR;
begin
  dep_0089152C(R);
  Result := R.C;
end;
end.
