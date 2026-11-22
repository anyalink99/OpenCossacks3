unit GB0080793C;
interface
type
TV0080793C = class(TObject) Pad0: array[0..7] of Byte; FCount: Integer; function dep_0089DF30(I: Integer): Pointer; function sub_0080793C(I: Integer): TObject; end;
implementation
function TV0080793C.dep_0089DF30(I: Integer): Pointer;
begin Result := nil; end;
function TV0080793C.sub_0080793C(I: Integer): TObject;
begin if (I > -1) and (I < FCount) then Result := TObject(dep_0089DF30(I)) else Result := nil; end;
end.
