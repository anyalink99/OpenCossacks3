unit GB00843654W0;
interface
type
TV00843654 = class;
TW00843654_1 = class;
TW00843654_2 = class;
TW00843654_3 = class;
TV00843654 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: Byte;
  Pad1: array[0..2] of Byte;
  F1C: TW00843654_2;
  F20: AnsiString;
  F24: Byte;
  Pad2: array[0..2] of Byte;
  F28: TW00843654_3;
  F2C: Byte;
  Pad3: array[0..2] of Byte;
  F30: AnsiString;
  F34: Byte;
  procedure dep_00839454(P0: TObject);
  procedure sub_00843654(A: TW00843654_1);
end;
TW00843654_1 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  F18: Byte;
  Pad1: array[0..2] of Byte;
  F1C: Integer;
  F20: AnsiString;
  F24: Byte;
  Pad2: array[0..2] of Byte;
  F28: Integer;
  F2C: Byte;
  Pad3: array[0..2] of Byte;
  F30: AnsiString;
  F34: Byte;
end;
TW00843654_2 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TW00843654_3 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2(P0: Integer); virtual;
end;
TC00838818 = class(TW00843654_1) end;
implementation
procedure TV00843654.dep_00839454(P0: TObject);
begin end;
procedure TW00843654_2.V0;
begin end;
procedure TW00843654_2.V1;
begin end;
procedure TW00843654_2.V2(P0: Integer);
begin end;
procedure TW00843654_3.V0;
begin end;
procedure TW00843654_3.V1;
begin end;
procedure TW00843654_3.V2(P0: Integer);
begin end;
procedure TV00843654.sub_00843654(A: TW00843654_1);
begin
  dep_00839454(A);
  if A = nil then Exit;
  if not (A is TC00838818) then Exit;
with TW00843654_1(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
  Self.F14 := F14;
  Self.F18 := F18;
  Self.F1C.V2(F1C);
  Self.F20 := F20;
  Self.F24 := F24;
  Self.F28.V2(F28);
  Self.F2C := F2C;
  Self.F30 := F30;
  Self.F34 := F34;
end;
end;
end.
