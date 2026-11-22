unit GB00730D6C;
interface
type
TV00730D6C = class(TObject) Pad0: array[0..7] of Byte; FCount: Integer; function dep_0089DF30(I: Integer): Pointer; function sub_00730D6C(I: Integer): TObject; end;
implementation
function TV00730D6C.dep_0089DF30(I: Integer): Pointer;
begin Result := nil; end;
function TV00730D6C.sub_00730D6C(I: Integer): TObject;
begin if (I > -1) and (I < FCount) then Result := TObject(dep_0089DF30(I)) else Result := nil; end;
end.
