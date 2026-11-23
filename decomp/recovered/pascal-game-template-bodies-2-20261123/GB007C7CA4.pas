unit GB007C7CA4;
interface
type
TV007C7CA4 = class;
TW007C7CA4 = class;
TV007C7CA4 = class(TObject) Pad0: array[0..159] of Byte; FX: TW007C7CA4; function sub_007C7CA4(B: Pointer): TObject; end;
TW007C7CA4 = class(TObject)  function dep_00568C8C(B: Pointer): Pointer; end;
implementation
function TW007C7CA4.dep_00568C8C(B: Pointer): Pointer;
begin Result := nil; end;
function TV007C7CA4.sub_007C7CA4(B: Pointer): TObject;
begin Result := TObject(FX.dep_00568C8C(B)); end;
end.
