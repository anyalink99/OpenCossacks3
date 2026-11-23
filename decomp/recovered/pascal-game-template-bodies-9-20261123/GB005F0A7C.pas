unit GB005F0A7C;
interface
type
TD005F0A7C = class(TObject) constructor dep_005F0C10; end;
TD005F0A7CC = class of TD005F0A7C;
var dep_005F0A18: TD005F0A7CC;
var dep_009043C0: TD005F0A7C;
function sub_005F0A7C: TD005F0A7C;
implementation
constructor TD005F0A7C.dep_005F0C10;
begin end;
function sub_005F0A7C: TD005F0A7C;
begin if dep_009043C0 = nil then dep_009043C0 := dep_005F0A18.dep_005F0C10; Result := dep_009043C0; end;
end.
