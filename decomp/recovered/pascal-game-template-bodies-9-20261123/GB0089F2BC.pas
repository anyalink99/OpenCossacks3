unit GB0089F2BC;
interface
type
TD0089F2BC = class(TObject) constructor dep_00474E04(AOwner: TObject); end;
TD0089F2BCC = class of TD0089F2BC;
var dep_0089F044: TD0089F2BCC;
var dep_0090543C: TD0089F2BC;
function sub_0089F2BC: TD0089F2BC;
implementation
constructor TD0089F2BC.dep_00474E04(AOwner: TObject);
begin end;
function sub_0089F2BC: TD0089F2BC;
begin if dep_0090543C = nil then dep_0090543C := dep_0089F044.dep_00474E04(nil); Result := dep_0090543C; end;
end.
