unit GB0089ED84;
interface
type
TD0089ED84 = class(TObject) constructor dep_00474E04(AOwner: TObject); end;
TD0089ED84C = class of TD0089ED84;
var dep_0089EAB0: TD0089ED84C;
var dep_00905434: TD0089ED84;
function sub_0089ED84: TD0089ED84;
implementation
constructor TD0089ED84.dep_00474E04(AOwner: TObject);
begin end;
function sub_0089ED84: TD0089ED84;
begin if dep_00905434 = nil then dep_00905434 := dep_0089EAB0.dep_00474E04(nil); Result := dep_00905434; end;
end.
