unit GB00596D9C;
interface
type
TV00596D9C = class;
TW00596D9C = class;
TV00596D9C = class(TObject) Pad0: array[0..15] of Byte; FX: TW00596D9C; function sub_00596D9C(B: Pointer): TObject; end;
TW00596D9C = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW00596D9C.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV00596D9C.sub_00596D9C(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
