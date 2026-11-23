unit GB00585A2C;
interface
type
TV00585A2C = class;
TW00585A2C_1 = class;
TW00585A2C_2 = class;
TV00585A2C = class(TObject)
  function dep_00585A24: Integer;
  function dep_005859F0(P0: Integer): TW00585A2C_1;
  function sub_00585A2C(A: TW00585A2C_2): Integer;
end;
TW00585A2C_1 = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: Integer;
end;
TW00585A2C_2 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TV00585A2C.dep_00585A24: Integer;
begin Result := 0; end;
function TV00585A2C.dep_005859F0(P0: Integer): TW00585A2C_1;
begin Result := nil; end;
function TW00585A2C_2.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function TV00585A2C.sub_00585A2C(A: TW00585A2C_2): Integer;
var L0: Integer; I1: Integer;
begin
  Result := -1;
  L0 := dep_00585A24;
  for I1 := 0 to (L0 - 1) do begin
if A.dep_0040BE30(dep_005859F0(I1).F58) then begin
Result := I1;
Break;
end;
end;
end;
end.
