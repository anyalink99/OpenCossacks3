unit GB00807730;
interface
type
TV00807730 = class(TObject) Pad0: array[0..7] of Byte; FCount: Integer; function dep_0089DF30(I: Integer): Pointer; function sub_00807730(I: Integer): TObject; end;
implementation
function TV00807730.dep_0089DF30(I: Integer): Pointer;
begin Result := nil; end;
function TV00807730.sub_00807730(I: Integer): TObject;
begin if (I > -1) and (I < FCount) then Result := TObject(dep_0089DF30(I)) else Result := nil; end;
end.
