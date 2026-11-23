unit GB007E6C28;
interface
type
TW007E6C28_0 = class;
TV007E6C28 = class;
TW007E6C28_2 = class;
TW007E6C28_3 = class;
TW007E6C28_4 = class;
TW007E6C28_5 = class;
TW007E6C28_6 = class;
TW007E6C28_0 = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: TW007E6C28_2;
  Pad1: array[0..91] of Byte;
  FA4: TW007E6C28_3;
  Pad2: array[0..23] of Byte;
  FC0: TW007E6C28_4;
  FC4: TW007E6C28_5;
  FC8: TW007E6C28_6;
  procedure dep_004CF6D4(P0: Single);
  procedure dep_004CF6F4(P0: Single);
  procedure dep_004CF78C(P0: Single);
  procedure dep_004CF7AC(P0: Single);
  procedure dep_004CF7CC(P0: Single);
  procedure dep_004CF69C(P0: Byte);
  procedure dep_004CF74C(P0: Byte);
end;
TV007E6C28 = class(TObject)
  F4: Integer;
  Pad0: array[0..11] of Byte;
  F14: Integer;
  Pad1: array[0..11] of Byte;
  F24: Single;
  F28: Single;
  F2C: Single;
  F30: Single;
  F34: Single;
  F38: Byte;
  Pad2: array[0..2] of Byte;
  F3C: Integer;
  Pad3: array[0..11] of Byte;
  F4C: Integer;
  Pad4: array[0..11] of Byte;
  F5C: Integer;
  Pad5: array[0..11] of Byte;
  F6C: Byte;
  procedure sub_007E6C28(A: TW007E6C28_0);
end;
TW007E6C28_2 = class(TObject)
  procedure dep_00890CD0(var P0);
end;
TW007E6C28_3 = class(TObject)
  procedure dep_00890CD0(var P0);
end;
TW007E6C28_4 = class(TObject)
  procedure dep_004E9A90(var P0);
end;
TW007E6C28_5 = class(TObject)
  procedure dep_004E9A90(var P0);
end;
TW007E6C28_6 = class(TObject)
  procedure dep_004E9A90(var P0);
end;
implementation
procedure TW007E6C28_0.dep_004CF6D4(P0: Single);
begin end;
procedure TW007E6C28_0.dep_004CF6F4(P0: Single);
begin end;
procedure TW007E6C28_0.dep_004CF78C(P0: Single);
begin end;
procedure TW007E6C28_0.dep_004CF7AC(P0: Single);
begin end;
procedure TW007E6C28_0.dep_004CF7CC(P0: Single);
begin end;
procedure TW007E6C28_0.dep_004CF69C(P0: Byte);
begin end;
procedure TW007E6C28_0.dep_004CF74C(P0: Byte);
begin end;
procedure TW007E6C28_2.dep_00890CD0(var P0);
begin end;
procedure TW007E6C28_3.dep_00890CD0(var P0);
begin end;
procedure TW007E6C28_4.dep_004E9A90(var P0);
begin end;
procedure TW007E6C28_5.dep_004E9A90(var P0);
begin end;
procedure TW007E6C28_6.dep_004E9A90(var P0);
begin end;
procedure TV007E6C28.sub_007E6C28(A: TW007E6C28_0);
begin
  if A = nil then Exit;
  A.F44.dep_00890CD0(F4);
  A.FA4.dep_00890CD0(F14);
  A.dep_004CF6D4(F24);
  A.dep_004CF6F4(F28);
  A.dep_004CF78C(F2C);
  A.dep_004CF7AC(F30);
  A.dep_004CF7CC(F34);
  A.dep_004CF69C(F38);
  A.FC0.dep_004E9A90(F3C);
  A.FC4.dep_004E9A90(F4C);
  A.FC8.dep_004E9A90(F5C);
  A.dep_004CF74C(F6C);
end;
end.
