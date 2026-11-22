unit GB005DFBF8;
interface
type
TV005DFBF8 = class(TObject) Pad0: array[0..7] of Byte; FCount: Integer; function dep_0089DF30(I: Integer): Pointer; function sub_005DFBF8(I: Integer): TObject; end;
implementation
function TV005DFBF8.dep_0089DF30(I: Integer): Pointer;
begin Result := nil; end;
function TV005DFBF8.sub_005DFBF8(I: Integer): TObject;
begin if (I > -1) and (I < FCount) then Result := TObject(dep_0089DF30(I)) else Result := nil; end;
end.
