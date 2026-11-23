unit GB004D2C60;
interface
type
TW004D2C60_0 = class;
TV004D2C60 = class;
TW004D2C60_0 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  procedure dep_004D1840(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
  procedure dep_004D10C8(P0: Integer; P1: Byte; P2: Integer);
end;
TV004D2C60 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW004D2C60_0;
  F34: Integer;
  F38: Integer;
  Pad1: array[0..27] of Byte;
  F58: Integer;
  procedure sub_004D2C60;
end;
implementation
procedure TW004D2C60_0.dep_004D1840(P0: Integer; P1: Integer; P2: Integer; P3: Integer);
begin end;
procedure TW004D2C60_0.dep_004D10C8(P0: Integer; P1: Byte; P2: Integer);
begin end;
procedure TV004D2C60.sub_004D2C60;
begin
  if F30.F20 <> 0 then Exit;
  F30.dep_004D1840(0, 0, F34, F38);
  F30.dep_004D10C8(0, 1, F58);
end;
end.
