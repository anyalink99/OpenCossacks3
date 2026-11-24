unit GB007F9C5CW0;
interface
type
TW007F9C5C_0 = class;
TV007F9C5C = class;
TW007F9C5C_2 = class;
TW007F9C5C_0 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Integer;
  F18: Byte;
  F19: Byte;
  F1A: Byte;
  F1B: Byte;
  F1C: AnsiString;
  F20: Byte;
  F21: Byte;
  F22: Byte;
  F23: Byte;
  F24: Byte;
  F25: Byte;
  Pad1: array[0..1] of Byte;
  F28: AnsiString;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
end;
TV007F9C5C = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: TW007F9C5C_2;
  F18: Byte;
  F19: Byte;
  F1A: Byte;
  F1B: Byte;
  F1C: AnsiString;
  F20: Byte;
  F21: Byte;
  F22: Byte;
  F23: Byte;
  F24: Byte;
  F25: Byte;
  Pad1: array[0..1] of Byte;
  F28: AnsiString;
  F2C: Integer;
  F30: Integer;
  F34: Integer;
  F38: Integer;
  procedure sub_007F9C5C(A: TW007F9C5C_0);
end;
TW007F9C5C_2 = class(TObject)
  procedure dep_00875A64(P0: Integer);
end;
TC007F8A14 = class(TW007F9C5C_0) end;
implementation
procedure TW007F9C5C_2.dep_00875A64(P0: Integer);
begin end;
procedure TV007F9C5C.sub_007F9C5C(A: TW007F9C5C_0);
begin
  if not (A is TC007F8A14) then Exit;
with TW007F9C5C_0(A) do begin
  Self.F14.dep_00875A64(F14);
  Self.F18 := F18;
  Self.F19 := F19;
  Self.F1A := F1A;
  Self.F1B := F1B;
  Self.F1C := F1C;
  Self.F20 := F20;
  Self.F21 := F21;
  Self.F22 := F22;
  Self.F23 := F23;
  Self.F24 := F24;
  Self.F25 := F25;
  Self.F28 := F28;
  Self.F2C := F2C;
  Self.F30 := F30;
  Self.F34 := F34;
  Self.F38 := F38;
end;
end;
end.
