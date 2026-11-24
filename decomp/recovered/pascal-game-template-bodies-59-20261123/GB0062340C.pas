unit GB0062340C;
interface
type
TW0062340C_0 = class;
TV0062340C = class;
TW0062340C_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0062340C = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: Single;
  F2C: Single;
  F30: Single;
  Pad1: array[0..39] of Byte;
  F5C: Single;
  F60: Single;
  F64: Single;
  procedure dep_0062098C(P0: TObject; P1: Single; P2: Single; P3: Single);
  procedure sub_0062340C(A: TW0062340C_0; B: Integer; S0: Single; S1: Single; S2: Single);
end;
implementation
function TW0062340C_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TV0062340C.dep_0062098C(P0: TObject; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV0062340C.sub_0062340C(A: TW0062340C_0; B: Integer; S0: Single; S1: Single; S2: Single);
begin
  if A.dep_0040BE30('TargetPosition') then begin
F5C := S0;
F60 := S1;
F64 := S2;
end else begin
if A.dep_0040BE30('Direction') then begin
F28 := S0;
F2C := S1;
F30 := S2;
end else begin
dep_0062098C(A, S0, S1, S2);
end;
end;
end;
end.
