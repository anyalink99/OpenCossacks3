unit GB005A566C;
interface
type
TV005A566C = class;
TW005A566C_1 = class;
TW005A566C_2 = class;
TV005A566C = class(TObject)
  function dep_00425DDC: Integer;
  function dep_005A558C(P0: Integer): TW005A566C_1;
  function sub_005A566C(A: Integer): Integer;
end;
TW005A566C_1 = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW005A566C_2;
end;
TW005A566C_2 = class(TObject)
  function dep_0040BE30(P0: Integer): Boolean;
end;
implementation
function TV005A566C.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005A566C.dep_005A558C(P0: Integer): TW005A566C_1;
begin Result := nil; end;
function TW005A566C_2.dep_0040BE30(P0: Integer): Boolean;
begin Result := False; end;
function TV005A566C.sub_005A566C(A: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_005A558C(I1).F4C.dep_0040BE30(A) then begin
Result := Integer(dep_005A558C(I1));
Break;
end;
end;
end;
end.
