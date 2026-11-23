unit GB00629C20;
interface
type
TD00629C20 = class(TObject) constructor dep_00404544; procedure dep_0089DD90(P: TObject); end;
TD00629C20C = class of TD00629C20;
TV00629C20 = class(TObject) Pad0: array[0..7] of Byte; FX: TD00629C20; function sub_00629C20: TObject; end;
var dep_0061350C: TD00629C20C;
implementation
constructor TD00629C20.dep_00404544;
begin end;
procedure TD00629C20.dep_0089DD90(P: TObject);
begin end;
function TV00629C20.sub_00629C20: TObject;
begin Result := dep_0061350C.dep_00404544; FX.dep_0089DD90(Result); end;
end.
