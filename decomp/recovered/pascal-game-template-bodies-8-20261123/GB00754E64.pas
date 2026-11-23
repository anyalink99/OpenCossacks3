unit GB00754E64;
interface
type
TD00754E64 = class(TObject) constructor dep_00404544; procedure dep_0089DD90(P: TObject); end;
TD00754E64C = class of TD00754E64;
TV00754E64 = class(TObject) Pad0: array[0..11] of Byte; FX: TD00754E64; function sub_00754E64: TObject; end;
var dep_00754320: TD00754E64C;
implementation
constructor TD00754E64.dep_00404544;
begin end;
procedure TD00754E64.dep_0089DD90(P: TObject);
begin end;
function TV00754E64.sub_00754E64: TObject;
begin Result := dep_00754320.dep_00404544; FX.dep_0089DD90(Result); end;
end.
