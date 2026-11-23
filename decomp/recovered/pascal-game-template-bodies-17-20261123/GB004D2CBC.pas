unit GB004D2CBC;
interface
type
TV004D2CBC = class;
TW004D2CBC_1 = class;
TW004D2CBC_2 = class;
TV004D2CBC = class(TObject)
  Pad0: array[0..43] of Byte;
  F30: TW004D2CBC_2;
  procedure dep_004D2C60;
  procedure sub_004D2CBC(A: Integer; B: Integer; S0: Integer);
end;
TW004D2CBC_1 = class(TObject)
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
TW004D2CBC_2 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: TW004D2CBC_1;
  procedure dep_004D224C(P0: Integer; P1: Integer; P2: Integer);
end;
implementation
procedure TV004D2CBC.dep_004D2C60;
begin end;
procedure TW004D2CBC_1.V0;
begin end;
procedure TW004D2CBC_1.V1;
begin end;
procedure TW004D2CBC_1.V2;
begin end;
procedure TW004D2CBC_1.V3;
begin end;
procedure TW004D2CBC_1.V4;
begin end;
procedure TW004D2CBC_1.V5;
begin end;
procedure TW004D2CBC_1.V6;
begin end;
procedure TW004D2CBC_1.V7;
begin end;
procedure TW004D2CBC_1.V8;
begin end;
procedure TW004D2CBC_1.V9;
begin end;
function TW004D2CBC_1.V10: Boolean;
begin Result := False; end;
procedure TW004D2CBC_2.dep_004D224C(P0: Integer; P1: Integer; P2: Integer);
begin end;
procedure TV004D2CBC.sub_004D2CBC(A: Integer; B: Integer; S0: Integer);
begin
  dep_004D2C60;
  if not F30.F20.V10 then Exit;
  F30.dep_004D224C(A, B, S0);
end;
end.
