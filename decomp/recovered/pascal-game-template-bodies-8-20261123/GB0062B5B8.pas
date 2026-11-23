unit GB0062B5B8;
interface
type
TD0062B5B8 = class(TObject) constructor dep_00404544; procedure dep_0089DD90(P: TObject); end;
TD0062B5B8C = class of TD0062B5B8;
TV0062B5B8 = class(TObject) Pad0: array[0..7] of Byte; FX: TD0062B5B8; function sub_0062B5B8: TObject; end;
var dep_00613794: TD0062B5B8C;
implementation
constructor TD0062B5B8.dep_00404544;
begin end;
procedure TD0062B5B8.dep_0089DD90(P: TObject);
begin end;
function TV0062B5B8.sub_0062B5B8: TObject;
begin Result := dep_00613794.dep_00404544; FX.dep_0089DD90(Result); end;
end.
