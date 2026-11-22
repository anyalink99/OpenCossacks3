unit GB007298E0;
interface
type
TV007298E0 = class(TObject) Pad0: array[0..7] of Byte; FCount: Integer; function dep_0089DF30(I: Integer): Pointer; function sub_007298E0(I: Integer): TObject; end;
implementation
function TV007298E0.dep_0089DF30(I: Integer): Pointer;
begin Result := nil; end;
function TV007298E0.sub_007298E0(I: Integer): TObject;
begin if (I > -1) and (I < FCount) then Result := TObject(dep_0089DF30(I)) else Result := nil; end;
end.
