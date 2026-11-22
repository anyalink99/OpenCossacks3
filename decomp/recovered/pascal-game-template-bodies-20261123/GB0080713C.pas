unit GB0080713C;
interface
type
TV0080713C = class(TObject) Pad0: array[0..7] of Byte; FCount: Integer; function dep_00806914(I: Integer): Pointer; function sub_0080713C(I: Integer): TObject; end;
implementation
function TV0080713C.dep_00806914(I: Integer): Pointer;
begin Result := nil; end;
function TV0080713C.sub_0080713C(I: Integer): TObject;
begin if (I > -1) and (I < FCount) then Result := TObject(dep_00806914(I)) else Result := nil; end;
end.
