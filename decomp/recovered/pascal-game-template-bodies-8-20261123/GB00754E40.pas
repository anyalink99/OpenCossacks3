unit GB00754E40;
interface
type
TD00754E40 = class(TObject) constructor dep_00404544; procedure dep_0089DD90(P: TObject); end;
TD00754E40C = class of TD00754E40;
TV00754E40 = class(TObject) Pad0: array[0..7] of Byte; FX: TD00754E40; function sub_00754E40: TObject; end;
var dep_00754288: TD00754E40C;
implementation
constructor TD00754E40.dep_00404544;
begin end;
procedure TD00754E40.dep_0089DD90(P: TObject);
begin end;
function TV00754E40.sub_00754E40: TObject;
begin Result := dep_00754288.dep_00404544; FX.dep_0089DD90(Result); end;
end.
