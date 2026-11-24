unit GB0062334C;
interface
type
TW0062334C_0 = class;
TV0062334C = class;
TW0062334C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0062334C = class(TObject)
  Pad0: array[0..83] of Byte;
  F58: Boolean;
  F59: Boolean;
  F5A: Boolean;
  Pad1: array[0..28] of Byte;
  F78: Boolean;
  procedure dep_00620660(P0: TObject; P1: Byte);
  procedure sub_0062334C(A: TW0062334C_0; B: Byte);
end;
implementation
function TW0062334C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0062334C.dep_00620660(P0: TObject; P1: Byte);
begin end;
procedure TV0062334C.sub_0062334C(A: TW0062334C_0; B: Byte);
begin
  if A.dep_0040BE30('Fallen') then begin
F59 := Boolean(B);
end else begin
if A.dep_0040BE30('IsThrown') then begin
F58 := Boolean(B);
end else begin
if A.dep_0040BE30('RotateToTangent') then begin
F5A := Boolean(B);
end else begin
if A.dep_0040BE30('RayCastWater') then begin
F78 := Boolean(B);
end else begin
dep_00620660(A, B);
end;
end;
end;
end;
end;
end.
