unit GB004D2C90;
interface
type
TV004D2C90 = class;
TW004D2C90_1 = class;
TW004D2C90_2 = class;
TV004D2C90 = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW004D2C90_2;
  procedure dep_004D2C60;
  procedure sub_004D2C90(A: Integer);
end;
TW004D2C90_1 = class(TObject)
  procedure V0; virtual;
  procedure V1; virtual;
  procedure V2; virtual;
  procedure V3; virtual;
  procedure V4; virtual;
  procedure V5; virtual;
  procedure V6; virtual;
  procedure V7; virtual;
  procedure V8; virtual;
  procedure V9; virtual;
  function V10: Boolean; virtual;
end;
TW004D2C90_2 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW004D2C90_1;
  procedure dep_004D24D8(P0: Integer);
end;
implementation
procedure TV004D2C90.dep_004D2C60;
begin end;
procedure TW004D2C90_1.V0;
begin end;
procedure TW004D2C90_1.V1;
begin end;
procedure TW004D2C90_1.V2;
begin end;
procedure TW004D2C90_1.V3;
begin end;
procedure TW004D2C90_1.V4;
begin end;
procedure TW004D2C90_1.V5;
begin end;
procedure TW004D2C90_1.V6;
begin end;
procedure TW004D2C90_1.V7;
begin end;
procedure TW004D2C90_1.V8;
begin end;
procedure TW004D2C90_1.V9;
begin end;
function TW004D2C90_1.V10: Boolean;
begin Result := False; end;
procedure TW004D2C90_2.dep_004D24D8(P0: Integer);
begin end;
procedure TV004D2C90.sub_004D2C90(A: Integer);
begin
  dep_004D2C60;
  if not F30.F20.V10 then Exit;
  F30.dep_004D24D8(A);
end;
end.
