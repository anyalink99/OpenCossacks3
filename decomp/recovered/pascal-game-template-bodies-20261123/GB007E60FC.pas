unit GB007E60FC;
interface
type
TV007E60FC = class(TObject) Pad0: array[0..7] of Byte; FCount: Integer; function dep_0089DF30(I: Integer): Pointer; function sub_007E60FC(I: Integer): TObject; end;
implementation
function TV007E60FC.dep_0089DF30(I: Integer): Pointer;
begin Result := nil; end;
function TV007E60FC.sub_007E60FC(I: Integer): TObject;
begin if (I > -1) and (I < FCount) then Result := TObject(dep_0089DF30(I)) else Result := nil; end;
end.
