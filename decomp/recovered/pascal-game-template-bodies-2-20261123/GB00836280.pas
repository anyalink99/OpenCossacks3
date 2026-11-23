unit GB00836280;
interface
type
TV00836280 = class;
TW00836280 = class;
TV00836280 = class(TObject) Pad0: array[0..7] of Byte; FX: TW00836280; function sub_00836280(B: Pointer): TObject; end;
TW00836280 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW00836280.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV00836280.sub_00836280(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
