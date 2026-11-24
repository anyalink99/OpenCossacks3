unit GB00844780W0;
interface
type
TV00844780 = class;
TW00844780_1 = class;
TW00844780_2 = class;
TW00844780_3 = class;
TV00844780 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  F19: Byte;
  Pad2: array[0..1] of Byte;
  F1C: Integer;
  F20: TW00844780_2;
  F24: AnsiString;
  F28: AnsiString;
  F2C: TW00844780_3;
  procedure dep_00839454(P0: TObject);
  procedure sub_00844780(A: TW00844780_1);
end;
TW00844780_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Byte;
  Pad1: array[0..2] of Byte;
  F10: Integer;
  F14: Integer;
  F18: Byte;
  F19: Byte;
  Pad2: array[0..1] of Byte;
  F1C: Integer;
  F20: Integer;
  F24: AnsiString;
  F28: AnsiString;
  F2C: Integer;
end;
TW00844780_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TW00844780_3 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC00838A48 = class(TW00844780_1) end;
implementation
procedure TV00844780.dep_00839454(P0: TObject);
begin end;
procedure TW00844780_2.V0;
begin end;
procedure TW00844780_2.V1;
begin end;
procedure TW00844780_2.V2(P0: Integer);
begin end;
procedure TW00844780_3.V0;
begin end;
procedure TW00844780_3.V1;
begin end;
procedure TW00844780_3.V2(P0: Integer);
begin end;
procedure TV00844780.sub_00844780(A: TW00844780_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC00838A48) then Exit;
with TW00844780_1(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
  Self.F14 := F14;
  Self.F18 := F18;
  Self.F19 := F19;
  Self.F1C := F1C;
  Self.F20.V2(F20);
  Self.F24 := F24;
  Self.F28 := F28;
  Self.F2C.V2(F2C);
end;
end;
end.
