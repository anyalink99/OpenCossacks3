unit GB005B3948;
interface
type
TV005B3948 = class;
TW005B3948 = class;
TV005B3948 = class(TObject) Pad0: array[0..7] of Byte; FX: TW005B3948; function sub_005B3948(B: Pointer): TObject; end;
TW005B3948 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW005B3948.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV005B3948.sub_005B3948(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
