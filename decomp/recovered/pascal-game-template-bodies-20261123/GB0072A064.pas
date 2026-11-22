unit GB0072A064;
interface
type
TV0072A064 = class(TObject) Pad0: array[0..7] of Byte; FCount: Integer; function dep_0089DF30(I: Integer): Pointer; function sub_0072A064(I: Integer): TObject; end;
implementation
function TV0072A064.dep_0089DF30(I: Integer): Pointer;
begin Result := nil; end;
function TV0072A064.sub_0072A064(I: Integer): TObject;
begin if (I > -1) and (I < FCount) then Result := TObject(dep_0089DF30(I)) else Result := nil; end;
end.
