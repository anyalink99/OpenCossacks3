unit GB0053EC18;
interface
type
TD0053EC18 = class(TObject) constructor dep_00540490; end;
TD0053EC18C = class of TD0053EC18;
var dep_0053EBAC: TD0053EC18C;
var dep_0090303C: TD0053EC18;
function sub_0053EC18: TD0053EC18;
implementation
constructor TD0053EC18.dep_00540490;
begin end;
function sub_0053EC18: TD0053EC18;
begin if dep_0090303C = nil then dep_0090303C := dep_0053EBAC.dep_00540490; Result := dep_0090303C; end;
end.
