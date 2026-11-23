unit GB00596DB0;
interface
type
TV00596DB0 = class;
TW00596DB0 = class;
TV00596DB0 = class(TObject) Pad0: array[0..15] of Byte; FX: TW00596DB0; function sub_00596DB0(B: Pointer): TObject; end;
TW00596DB0 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW00596DB0.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV00596DB0.sub_00596DB0(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
