unit GB004F0E9C;
interface
type
TV004F0E9C = class;
TW004F0E9C_1 = class;
TW004F0E9C_2 = class;
TW004F0E9C_3 = class;
TV004F0E9C = class(TObject)
  Pad0: array[0..47] of Byte;
  F34: TW004F0E9C_1;
  Pad1: array[0..23] of Byte;
  F50: Integer;
  procedure sub_004F0E9C(A: Integer);
end;
TW004F0E9C_1 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004F0BE4(P0: Integer): TW004F0E9C_2;
end;
TW004F0E9C_2 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW004F0E9C_3;
end;
TW004F0E9C_3 = class(TObject)
  procedure dep_004EF1B0(P0: Integer);
end;
implementation
function TW004F0E9C_1.dep_00425DDC: Integer;
begin Result := 0; end;
function TW004F0E9C_1.dep_004F0BE4(P0: Integer): TW004F0E9C_2;
begin Result := nil; end;
procedure TW004F0E9C_3.dep_004EF1B0(P0: Integer);
begin end;
procedure TV004F0E9C.sub_004F0E9C(A: Integer);
var L0: Integer; I1: Integer;
begin
  F50 := A;
  L0 := F34.dep_00425DDC;
  for I1 := (L0 - 1) downto 0 do begin
F34.dep_004F0BE4(I1).F18.dep_004EF1B0(A);
end;
end;
end.
