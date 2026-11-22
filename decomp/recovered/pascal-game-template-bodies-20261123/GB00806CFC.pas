unit GB00806CFC;
interface
type
TV00806CFC = class(TObject) Pad0: array[0..7] of Byte; FCount: Integer; function dep_0089DF30(I: Integer): Pointer; function sub_00806CFC(I: Integer): TObject; end;
implementation
function TV00806CFC.dep_0089DF30(I: Integer): Pointer;
begin Result := nil; end;
function TV00806CFC.sub_00806CFC(I: Integer): TObject;
begin if (I > -1) and (I < FCount) then Result := TObject(dep_0089DF30(I)) else Result := nil; end;
end.
