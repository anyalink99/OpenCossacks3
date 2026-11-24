unit GB00616378;
interface
type
TW00616378_0 = class;
TV00616378 = class;
TW00616378_2 = class;
TW00616378_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV00616378 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Single;
  Pad1: array[0..11] of Byte;
  F28: TW00616378_2;
  procedure sub_00616378(A: TW00616378_0; B: Integer; S0: Single);
end;
TW00616378_2 = class(TObject)
  procedure dep_0061758C(P0: TObject; P1: Single);
end;
implementation
function TW00616378_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW00616378_2.dep_0061758C(P0: TObject; P1: Single);
begin end;
procedure TV00616378.sub_00616378(A: TW00616378_0; B: Integer; S0: Single);
begin
  if A.dep_0040BE30('ValFloat') then begin
F18 := S0;
end else begin
F28.dep_0061758C(A, S0);
end;
end;
end.
