unit GB00800764;
interface
type
TW00800764_0 = class;
TW00800764_1 = class;
TW00800764_2 = class;
TV00800764 = class;
TW00800764_4 = class;
TW00800764_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW00800764_1 = class(TObject)
  Pad0: array[0..191] of Byte;
  FC4: TW00800764_2;
  FC8: TW00800764_4;
end;
TW00800764_2 = class(TObject)
  procedure dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
end;
TV00800764 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW00800764_1;
  procedure sub_00800764(A: TW00800764_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
end;
TW00800764_4 = class(TObject)
  procedure dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
end;
implementation
function TW00800764_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW00800764_2.dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TW00800764_4.dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV00800764.sub_00800764(A: TW00800764_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
begin
  if A.dep_0040BE30('LowAtmColor') then begin
F14.FC4.dep_004E9BF0(S0, S1, S2, S3);
end else begin
if not A.dep_0040BE30('HighAtmColor') then Exit;
F14.FC8.dep_004E9BF0(S0, S1, S2, S3);
end;
end;
end.
