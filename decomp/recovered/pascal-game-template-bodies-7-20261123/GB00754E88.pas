unit GB00754E88;
interface
type
TV00754E88 = class;
TW00754E88 = class;
TV00754E88 = class(TObject) Pad0: array[0..3] of Byte; FX: TW00754E88; function sub_00754E88(B: Pointer): TObject; end;
TW00754E88 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW00754E88.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV00754E88.sub_00754E88(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
