unit GB0086E220W0;
interface
type
TW0086E220_0 = class;
TV0086E220 = class;
TW0086E220_2 = class;
TW0086E220_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: AnsiString;
  FC: Integer;
  F10: Integer;
  F14: Byte;
  Pad1: array[0..2] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: AnsiString;
  Pad2: array[0..7] of Byte;
  F2C: AnsiString;
  Pad3: array[0..3] of Byte;
  F34: Byte;
end;
TV0086E220 = class(TObject)
  F4: TW0086E220_2;
  F8: AnsiString;
  FC: Integer;
  F10: Integer;
  F14: Byte;
  Pad0: array[0..2] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: AnsiString;
  Pad1: array[0..7] of Byte;
  F2C: AnsiString;
  Pad2: array[0..3] of Byte;
  F34: Byte;
  procedure sub_0086E220(A: TW0086E220_0);
end;
TW0086E220_2 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: Integer;
end;
implementation
procedure TV0086E220.sub_0086E220(A: TW0086E220_0);
begin
  if A = nil then Exit;
with TW0086E220_0(A) do begin
  Self.F8 := F8;
  Self.FC := FC;
  Self.F10 := F10;
  Self.F14 := F14;
  Self.F18 := F18;
  Self.F1C := F1C;
  Self.F20 := F20;
  Self.F34 := F34;
  Self.F2C := F2C;
end;
  if F4 = nil then Exit;
  F4.F40 := -1;
end;
end.
