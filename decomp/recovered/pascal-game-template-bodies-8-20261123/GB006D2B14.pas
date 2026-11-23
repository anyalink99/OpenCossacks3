unit GB006D2B14;
interface
type
TD006D2B14 = class(TObject) constructor dep_006CCC24; procedure dep_0089DD90(P: TObject); end;
TD006D2B14C = class of TD006D2B14;
TV006D2B14 = class(TObject) Pad0: array[0..19] of Byte; FX: TD006D2B14; function sub_006D2B14: TObject; end;
var dep_006C88B0: TD006D2B14C;
implementation
constructor TD006D2B14.dep_006CCC24;
begin end;
procedure TD006D2B14.dep_0089DD90(P: TObject);
begin end;
function TV006D2B14.sub_006D2B14: TObject;
begin Result := dep_006C88B0.dep_006CCC24; FX.dep_0089DD90(Result); end;
end.
