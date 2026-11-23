unit GB00761174;
interface
type
TV00761174 = class;
TW00761174 = class;
TV00761174 = class(TObject) FX: TW00761174; Pad0: array[0..11] of Byte; FS: Integer; function sub_00761174: Pointer; end;
TW00761174 = class(TObject) Pad0: array[0..19] of Byte; FY: TW00761174; function dep_0076046C(I: Integer): Pointer; end;
implementation
function TW00761174.dep_0076046C(I: Integer): Pointer;
begin Result := nil; end;
function TV00761174.sub_00761174: Pointer;
begin Result := FX.FY.dep_0076046C(FS); end;
end.
