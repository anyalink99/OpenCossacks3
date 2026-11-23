unit GB00892900;
interface
type
TV00892900 = class;
TW00892900 = class;
TV00892900 = class(TObject) FX: TW00892900; function sub_00892900(B: Pointer): TObject; end;
TW00892900 = class(TObject)  function dep_00892598(B: Pointer): Pointer; end;
implementation
function TW00892900.dep_00892598(B: Pointer): Pointer;
begin Result := nil; end;
function TV00892900.sub_00892900(B: Pointer): TObject;
begin Result := TObject(FX.dep_00892598(B)); end;
end.
