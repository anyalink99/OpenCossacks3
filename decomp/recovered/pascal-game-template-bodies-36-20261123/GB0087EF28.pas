unit GB0087EF28;
interface
type
TW0087EF28_0 = class;
TV0087EF28 = class;
TW0087EF28_2 = class;
TW0087EF28_3 = class;
TW0087EF28_4 = class;
TW0087EF28_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TV0087EF28 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW0087EF28_2;
  F34: TW0087EF28_3;
  F38: TW0087EF28_4;
  procedure sub_0087EF28(A: TW0087EF28_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
end;
TW0087EF28_2 = class(TObject)
  procedure dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
end;
TW0087EF28_3 = class(TObject)
  procedure dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
end;
TW0087EF28_4 = class(TObject)
  procedure dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
end;
implementation
function TW0087EF28_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW0087EF28_2.dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TW0087EF28_3.dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TW0087EF28_4.dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV0087EF28.sub_0087EF28(A: TW0087EF28_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
begin
  if A.dep_0040BE30('InnerColor') then begin
F30.dep_004E9BF0(S0, S1, S2, S3);
end else begin
if A.dep_0040BE30('OuterColor') then begin
F34.dep_004E9BF0(S0, S1, S2, S3);
end else begin
if not A.dep_0040BE30('CoreColor') then Exit;
F38.dep_004E9BF0(S0, S1, S2, S3);
end;
end;
end;
end.
