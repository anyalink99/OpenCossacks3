unit GB007E6120;
interface
type
TD007E6120 = class(TObject) constructor dep_007E6064; end;
TD007E6120C = class of TD007E6120;
TV007E6120 = class(TObject) procedure dep_0089DD90(P: TObject); function sub_007E6120: TObject; end;
var dep_007E43FC: TD007E6120C;
implementation
constructor TD007E6120.dep_007E6064;
begin end;
procedure TV007E6120.dep_0089DD90(P: TObject);
begin end;
function TV007E6120.sub_007E6120: TObject;
begin Result := dep_007E43FC.dep_007E6064; dep_0089DD90(Result); end;
end.
