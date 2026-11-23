unit GB005E01C0;
interface
type
TD005E01C0 = class(TObject) constructor dep_005E0050; end;
TD005E01C0C = class of TD005E01C0;
TV005E01C0 = class(TObject) procedure dep_0089DD90(P: TObject); function sub_005E01C0: TObject; end;
var dep_005DFD14: TD005E01C0C;
implementation
constructor TD005E01C0.dep_005E0050;
begin end;
procedure TV005E01C0.dep_0089DD90(P: TObject);
begin end;
function TV005E01C0.sub_005E01C0: TObject;
begin Result := dep_005DFD14.dep_005E0050; dep_0089DD90(Result); end;
end.
