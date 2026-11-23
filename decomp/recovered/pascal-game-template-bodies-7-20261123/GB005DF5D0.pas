unit GB005DF5D0;
interface
type
TV005DF5D0 = class;
TW005DF5D0 = class;
TV005DF5D0 = class(TObject) FX: TW005DF5D0; function sub_005DF5D0(B: Pointer): TObject; end;
TW005DF5D0 = class(TObject)  function dep_0089DF30(B: Pointer): Pointer; end;
implementation
function TW005DF5D0.dep_0089DF30(B: Pointer): Pointer;
begin Result := nil; end;
function TV005DF5D0.sub_005DF5D0(B: Pointer): TObject;
begin Result := TObject(FX.dep_0089DF30(B)); end;
end.
