unit GB005AC67C;
interface
type
TV005AC67C = class;
TW005AC67C = class;
TV005AC67C = class(TObject) Pad0: array[0..91] of Byte; FX: TW005AC67C; function sub_005AC67C(B: Pointer): TObject; end;
TW005AC67C = class(TObject)  function dep_00424D50(B: Pointer): Pointer; end;
implementation
function TW005AC67C.dep_00424D50(B: Pointer): Pointer;
begin Result := nil; end;
function TV005AC67C.sub_005AC67C(B: Pointer): TObject;
begin Result := TObject(FX.dep_00424D50(B)); end;
end.
