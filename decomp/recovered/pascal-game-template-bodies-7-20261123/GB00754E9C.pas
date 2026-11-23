unit GB00754E9C;
interface
type
TV00754E9C = class;
TW00754E9C = class;
TV00754E9C = class(TObject) Pad0: array[0..7] of Byte; FX: TW00754E9C; function sub_00754E9C(B: Pointer): TObject; end;
TW00754E9C = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW00754E9C.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV00754E9C.sub_00754E9C(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
