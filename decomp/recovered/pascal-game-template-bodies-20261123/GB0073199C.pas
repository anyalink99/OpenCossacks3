unit GB0073199C;
interface
type
TV0073199C = class(TObject) Pad0: array[0..7] of Byte; FCount: Integer; function dep_0089DF30(I: Integer): Pointer; function sub_0073199C(I: Integer): TObject; end;
implementation
function TV0073199C.dep_0089DF30(I: Integer): Pointer;
begin Result := nil; end;
function TV0073199C.sub_0073199C(I: Integer): TObject;
begin if (I > -1) and (I < FCount) then Result := TObject(dep_0089DF30(I)) else Result := nil; end;
end.
