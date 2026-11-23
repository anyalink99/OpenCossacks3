unit GB00754EB0;
interface
type
TV00754EB0 = class;
TW00754EB0 = class;
TV00754EB0 = class(TObject) Pad0: array[0..11] of Byte; FX: TW00754EB0; function sub_00754EB0(B: Pointer): TObject; end;
TW00754EB0 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW00754EB0.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV00754EB0.sub_00754EB0(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
