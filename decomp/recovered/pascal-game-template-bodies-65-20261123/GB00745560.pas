unit GB00745560;
interface
type
TW00745560_0 = class;
TV00745560 = class;
TW00745560_2 = class;
TW00745560_3 = class;
TW00745560_0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
end;
TV00745560 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW00745560_3;
  Pad1: array[0..3] of Byte;
  F30: TW00745560_2;
  function sub_00745560: Integer;
end;
TW00745560_2 = class(TObject)
  function dep_0074A2E4: TW00745560_0;
end;
TW00745560_3 = class(TObject)
  function dep_0078F90C(P0: Integer): Integer;
end;
implementation
function TW00745560_2.dep_0074A2E4: TW00745560_0;
begin Result := nil; end;
function TW00745560_3.dep_0078F90C(P0: Integer): Integer;
begin Result := 0; end;
function TV00745560.sub_00745560: Integer;
var T0: TW00745560_0;
begin
  Result := 0;
  T0 := F30.dep_0074A2E4;
  if T0 <> nil then begin
Result := F28.dep_0078F90C(T0.F14);
end;
end;
end.
