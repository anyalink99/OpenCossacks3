unit GB0056DDC8;
interface
var dep_0056D748: TClass;
function sub_0056DDC8(A: Integer; P: TObject): Boolean;
implementation
function sub_0056DDC8(A: Integer; P: TObject): Boolean;
begin
  Result := P is dep_0056D748;
  P := P;
end;
end.
