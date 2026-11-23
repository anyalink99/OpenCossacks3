unit GB008C3A98;
interface
type
TD008C3A98 = class(TObject) constructor dep_0089DD0C; end;
TD008C3A98C = class of TD008C3A98;
var dep_0089D1DC: TD008C3A98C;
var dep_009059C0: TD008C3A98;
function sub_008C3A98: TD008C3A98;
implementation
constructor TD008C3A98.dep_0089DD0C;
begin end;
function sub_008C3A98: TD008C3A98;
begin if dep_009059C0 = nil then dep_009059C0 := dep_0089D1DC.dep_0089DD0C; Result := dep_009059C0; end;
end.
