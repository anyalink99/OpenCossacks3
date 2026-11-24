unit GB0083B1D8W0;
interface
type
TV0083B1D8 = class;
TW0083B1D8_1 = class;
TW0083B1D8_2 = class;
TW0083B1D8_3 = class;
TW0083B1D8_4 = class;
TV0083B1D8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  Pad1: array[0..2] of Byte;
  F20: TW0083B1D8_2;
  F24: Byte;
  F25: Byte;
  F26: Byte;
  F27: Byte;
  F28: Byte;
  F29: Byte;
  F2A: Byte;
  F2B: Byte;
  F2C: TW0083B1D8_3;
  F30: Byte;
  Pad2: array[0..2] of Byte;
  F34: TW0083B1D8_4;
  procedure dep_00839454(P0: TObject);
  procedure sub_0083B1D8(A: TW0083B1D8_1);
end;
TW0083B1D8_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  Pad1: array[0..2] of Byte;
  F20: Integer;
  F24: Byte;
  F25: Byte;
  F26: Byte;
  F27: Byte;
  F28: Byte;
  F29: Byte;
  F2A: Byte;
  F2B: Byte;
  F2C: Integer;
  F30: Byte;
  Pad2: array[0..2] of Byte;
  F34: Integer;
end;
TW0083B1D8_2 = class(TObject)
  procedure dep_0084A05C(P0: Integer);
end;
TW0083B1D8_3 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TW0083B1D8_4 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC00837198 = class(TW0083B1D8_1) end;
implementation
procedure TV0083B1D8.dep_00839454(P0: TObject);
begin end;
procedure TW0083B1D8_2.dep_0084A05C(P0: Integer);
begin end;
procedure TW0083B1D8_3.V0;
begin end;
procedure TW0083B1D8_3.V1;
begin end;
procedure TW0083B1D8_3.V2(P0: Integer);
begin end;
procedure TW0083B1D8_4.V0;
begin end;
procedure TW0083B1D8_4.V1;
begin end;
procedure TW0083B1D8_4.V2(P0: Integer);
begin end;
procedure TV0083B1D8.sub_0083B1D8(A: TW0083B1D8_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC00837198) then Exit;
with TW0083B1D8_1(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
  Self.F14 := F14;
  Self.F18 := F18;
  Self.F1C := F1C;
  Self.F20.dep_0084A05C(F20);
  Self.F24 := F24;
  Self.F25 := F25;
  Self.F26 := F26;
  Self.F27 := F27;
  Self.F28 := F28;
  Self.F29 := F29;
  Self.F2A := F2A;
  Self.F2B := F2B;
  Self.F2C.V2(F2C);
  Self.F30 := F30;
  Self.F34.V2(F34);
end;
end;
end.
