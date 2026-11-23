unit GB007FACC4;
interface
type
TW007FACC4_0 = class;
TW007FACC4_1 = class;
TW007FACC4_2 = class;
TV007FACC4 = class;
TW007FACC4_4 = class;
TW007FACC4_5 = class;
TW007FACC4_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW007FACC4_1 = class(TObject)
  Pad0: array[0..199] of Byte;
  FCC: TW007FACC4_2;
  Pad1: array[0..7] of Byte;
  FD8: TW007FACC4_4;
  Pad2: array[0..11] of Byte;
  FE8: TW007FACC4_5;
end;
TW007FACC4_2 = class(TObject)
  procedure dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
end;
TV007FACC4 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW007FACC4_1;
  procedure sub_007FACC4(A: TW007FACC4_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
end;
TW007FACC4_4 = class(TObject)
  procedure dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
end;
TW007FACC4_5 = class(TObject)
  procedure dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
end;
implementation
function TW007FACC4_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW007FACC4_2.dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TW007FACC4_4.dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TW007FACC4_5.dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV007FACC4.sub_007FACC4(A: TW007FACC4_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
begin
  if A.dep_0040BE30('StartColor') then begin
F14.FCC.dep_004E9BF0(S0, S1, S2, S3);
end else begin
if A.dep_0040BE30('LifeColor') then begin
F14.FD8.dep_004E9BF0(S0, S1, S2, S3);
end else begin
if A.dep_0040BE30('EndColor') then begin
F14.FE8.dep_004E9BF0(S0, S1, S2, S3);
end else begin
if not A.dep_0040BE30('CurrTimeColor') then Exit;
F14.FCC.dep_004E9BF0(S0, S1, S2, S3);
F14.FD8.dep_004E9BF0(S0, S1, S2, S3);
F14.FE8.dep_004E9BF0(S0, S1, S2, S3);
end;
end;
end;
end;
end.
