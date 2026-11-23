unit GB0089FA2C;
interface
type
TD0089FA2C = class(TObject) constructor dep_008A0354(AOwner: TObject); end;
TD0089FA2CC = class of TD0089FA2C;
var dep_0089F7C8: TD0089FA2CC;
var dep_00905448: TD0089FA2C;
function sub_0089FA2C: TD0089FA2C;
implementation
constructor TD0089FA2C.dep_008A0354(AOwner: TObject);
begin end;
function sub_0089FA2C: TD0089FA2C;
begin if dep_00905448 = nil then dep_00905448 := dep_0089F7C8.dep_008A0354(nil); Result := dep_00905448; end;
end.
