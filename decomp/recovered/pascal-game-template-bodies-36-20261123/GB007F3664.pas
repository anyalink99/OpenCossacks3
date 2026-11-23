unit GB007F3664;
interface
type
TW007F3664_0 = class;
TW007F3664_1 = class;
TW007F3664_2 = class;
TV007F3664 = class;
TW007F3664_4 = class;
TW007F3664_5 = class;
TW007F3664_6 = class;
TW007F3664_0 = class(TObject)
  function dep_0040BE30(const P0: AnsiString): Boolean;
end;
TW007F3664_1 = class(TObject)
  Pad0: array[0..223] of Byte;
  FE4: TW007F3664_2;
  Pad1: array[0..3] of Byte;
  FEC: TW007F3664_4;
  Pad2: array[0..3] of Byte;
  FF4: TW007F3664_5;
  Pad3: array[0..211] of Byte;
  F1CC: TW007F3664_6;
  procedure dep_007EFA0C;
end;
TW007F3664_2 = class(TObject)
  procedure dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
end;
TV007F3664 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW007F3664_1;
  procedure dep_007F825C(P0: TObject; P1: Single; P2: Single; P3: Single; P4: Single);
  procedure sub_007F3664(A: TW007F3664_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
end;
TW007F3664_4 = class(TObject)
  procedure dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
end;
TW007F3664_5 = class(TObject)
  procedure dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
end;
TW007F3664_6 = class(TObject)
  procedure dep_004AA1CC(P0: Single; P1: Single; P2: Single; P3: Single);
end;
implementation
function TW007F3664_0.dep_0040BE30(const P0: AnsiString): Boolean;
begin Result := False; end;
procedure TW007F3664_1.dep_007EFA0C;
begin end;
procedure TW007F3664_2.dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV007F3664.dep_007F825C(P0: TObject; P1: Single; P2: Single; P3: Single; P4: Single);
begin end;
procedure TW007F3664_4.dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TW007F3664_5.dep_004E9BF0(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TW007F3664_6.dep_004AA1CC(P0: Single; P1: Single; P2: Single; P3: Single);
begin end;
procedure TV007F3664.sub_007F3664(A: TW007F3664_0; B: Integer; S0: Single; S1: Single; S2: Single; S3: Single);
begin
  if A.dep_0040BE30('StartColor') then begin
F14.FE4.dep_004E9BF0(S0, S1, S2, S3);
end else begin
if A.dep_0040BE30('LifeColor') then begin
F14.FEC.dep_004E9BF0(S0, S1, S2, S3);
end else begin
if A.dep_0040BE30('EndColor') then begin
F14.FF4.dep_004E9BF0(S0, S1, S2, S3);
end else begin
if A.dep_0040BE30('AxisAlignedToCamAng') then begin
F14.dep_007EFA0C;
F14.F1CC.dep_004AA1CC(S0, S1, S2, S3);
end else begin
dep_007F825C(A, S0, S1, S2, S3);
end;
end;
end;
end;
end;
end.
