unit GB007C7458;
interface
type
TV007C7458 = class;
TW007C7458 = class;
TV007C7458 = class(TObject) Pad0: array[0..159] of Byte; FX: TW007C7458; function sub_007C7458(B: Pointer): TObject; end;
TW007C7458 = class(TObject)  function dep_00568BDC(B: Pointer): Pointer; end;
implementation
function TW007C7458.dep_00568BDC(B: Pointer): Pointer;
begin Result := nil; end;
function TV007C7458.sub_007C7458(B: Pointer): TObject;
begin Result := TObject(FX.dep_00568BDC(B)); end;
end.
