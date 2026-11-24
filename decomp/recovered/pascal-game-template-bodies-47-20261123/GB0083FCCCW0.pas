unit GB0083FCCCW0;
interface
type
TV0083FCCC = class;
TW0083FCCC_1 = class;
TW0083FCCC_2 = class;
TV0083FCCC = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: TW0083FCCC_2;
  F14: AnsiString;
  F18: AnsiString;
  F1C: AnsiString;
  F20: Byte;
  F21: Byte;
  Pad2: array[0..1] of Byte;
  F24: Integer;
  F28: AnsiString;
  F2C: Integer;
  F30: AnsiString;
  F34: Integer;
  F38: AnsiString;
  F3C: Integer;
  F40: AnsiString;
  F44: Integer;
  procedure dep_00839454(P0: TObject);
  procedure sub_0083FCCC(A: TW0083FCCC_1);
end;
TW0083FCCC_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: Integer;
  F14: AnsiString;
  F18: AnsiString;
  F1C: AnsiString;
  F20: Byte;
  F21: Byte;
  Pad2: array[0..1] of Byte;
  F24: Integer;
  F28: AnsiString;
  F2C: Integer;
  F30: AnsiString;
  F34: Integer;
  F38: AnsiString;
  F3C: Integer;
  F40: AnsiString;
  F44: Integer;
end;
TW0083FCCC_2 = class(TObject)
  procedure dep_00863EB8(P0: Integer);
end;
TC00837910 = class(TW0083FCCC_1) end;
implementation
procedure TV0083FCCC.dep_00839454(P0: TObject);
begin end;
procedure TW0083FCCC_2.dep_00863EB8(P0: Integer);
begin end;
procedure TV0083FCCC.sub_0083FCCC(A: TW0083FCCC_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC00837910) then Exit;
with TW0083FCCC_1(A) do begin
  Self.FC := FC;
  Self.F10.dep_00863EB8(F10);
  Self.F14 := F14;
  Self.F18 := F18;
  Self.F1C := F1C;
  Self.F20 := F20;
  Self.F21 := F21;
  Self.F24 := F24;
  Self.F30 := F30;
  Self.F34 := F34;
  Self.F38 := F38;
  Self.F3C := F3C;
  Self.F40 := F40;
  Self.F44 := F44;
  Self.F28 := F28;
  Self.F2C := F2C;
end;
end;
end.
