unit GB007CA388;
interface
type
TV007CA388 = class;
TW007CA388_1 = class;
TW007CA388_2 = class;
TW007CA388_3 = class;
TW007CA388_4 = class;
TV007CA388 = class(TObject)
  Pad0: array[0..163] of Byte;
  FA8: TW007CA388_1;
  Pad1: array[0..27] of Byte;
  FC8: TW007CA388_4;
  Pad2: array[0..171] of Byte;
  F178: Single;
  F17C: Integer;
  procedure dep_007CA4F8(P0: Integer);
  procedure sub_007CA388(A: Integer; B: Integer; S0: Single);
end;
TW007CA388_1 = class(TObject)
  procedure dep_0078F6D0(P0: TObject);
  procedure dep_0078F698(P0: TObject; P1: Integer; P2: Single);
end;
TW007CA388_2 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW007CA388_3;
end;
TW007CA388_3 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TV007CA388;
  procedure dep_00863A54(P0: Integer);
  procedure dep_00863984;
end;
TW007CA388_4 = class(TObject)
  Pad0: array[0..35] of Byte;
  F28: TW007CA388_2;
end;
implementation
procedure TV007CA388.dep_007CA4F8(P0: Integer);
begin end;
procedure TW007CA388_1.dep_0078F6D0(P0: TObject);
begin end;
procedure TW007CA388_1.dep_0078F698(P0: TObject; P1: Integer; P2: Single);
begin end;
procedure TW007CA388_3.dep_00863A54(P0: Integer);
begin end;
procedure TW007CA388_3.dep_00863984;
begin end;
procedure TV007CA388.sub_007CA388(A: Integer; B: Integer; S0: Single);
var L0: Integer;
begin
  if F178 > 0.0 then begin
L0 := F17C;
FA8.dep_0078F6D0(Self);
FC8.F28.F10.dep_00863A54((L0 - 1));
FC8.F28.F10.F10 := Self;
FC8.F28.F10.dep_00863984;
end;
  if A < 0 then Exit;
  if S0 <= 0.0 then begin
dep_007CA4F8(A);
end else begin
FA8.dep_0078F698(Self, A, S0);
end;
end;
end.
