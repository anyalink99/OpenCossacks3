unit GB004CC37C;
interface
type
TW004CC37C_0 = class;
TV004CC37C = class;
TW004CC37C_2 = class;
TW004CC37C_0 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
end;
TV004CC37C = class(TObject)
  Pad0: array[0..71] of Byte;
  F4C: TW004CC37C_2;
  procedure sub_004CC37C(A: TW004CC37C_0);
end;
TW004CC37C_2 = class(TObject)
  procedure dep_00890C10(P0: Single; P1: Single; P2: Single);
end;
function dep_004A38BC(var P0): Boolean;
implementation
procedure TW004CC37C_2.dep_00890C10(P0: Single; P1: Single; P2: Single);
begin end;
function dep_004A38BC(var P0): Boolean;
begin Result := False; end;
procedure TV004CC37C.sub_004CC37C(A: TW004CC37C_0);
begin
  if dep_004A38BC(A.F1C) then Exit;
  F4C.dep_00890C10(A.F1C, A.F20, A.F24);
end;
end.
