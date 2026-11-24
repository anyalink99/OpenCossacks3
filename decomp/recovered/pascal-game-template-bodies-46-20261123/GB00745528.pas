unit GB00745528;
interface
type
TV00745528 = class;
TW00745528_1 = class;
TW00745528_2 = class;
TW00745528_3 = class;
TV00745528 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW00745528_3;
  Pad1: array[0..3] of Byte;
  F30: TW00745528_1;
  function sub_00745528(A: Integer): Integer;
end;
TW00745528_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_0074A2B8(P0: Integer): TW00745528_2;
end;
TW00745528_2 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
end;
TW00745528_3 = class(TObject)
  function dep_0078F90C(P0: Integer): Integer;
end;
implementation
function TW00745528_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW00745528_1.dep_0074A2B8(P0: Integer): TW00745528_2;
begin Result := nil; end;
function TW00745528_3.dep_0078F90C(P0: Integer): Integer;
begin Result := 0; end;
function TV00745528.sub_00745528(A: Integer): Integer;
var L0: Integer;
begin
  L0 := 0;
  if (A > -1) and (A < F30.dep_00425DDC) then begin
L0 := F28.dep_0078F90C(F30.dep_0074A2B8(A).F14);
end;
  Result := L0;
end;
end.
