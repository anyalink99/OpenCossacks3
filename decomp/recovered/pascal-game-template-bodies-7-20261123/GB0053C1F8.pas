unit GB0053C1F8;
interface
type
TV0053C1F8 = class;
TW0053C1F8 = class;
TV0053C1F8 = class(TObject) Pad0: array[0..3] of Byte; FX: TW0053C1F8; function sub_0053C1F8(B: Pointer): TObject; end;
TW0053C1F8 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW0053C1F8.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV0053C1F8.sub_0053C1F8(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
