unit GB004CC900I0;
interface
type
TV004CC900 = class;
TW004CC900_1 = class;
TV004CC900 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_004C49A8(P0: Integer): TW004CC900_1;
  procedure sub_004CC900(A: Integer);
end;
TW004CC900_1 = class(TObject)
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
  procedure V10; virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13(P0: Integer); virtual;
end;
implementation
function TV004CC900.dep_004C49A8(P0: Integer): TW004CC900_1;
begin Result := nil; end;
procedure TW004CC900_1.V0;
begin end;
procedure TW004CC900_1.V1;
begin end;
procedure TW004CC900_1.V2;
begin end;
procedure TW004CC900_1.V3;
begin end;
procedure TW004CC900_1.V4;
begin end;
procedure TW004CC900_1.V5;
begin end;
procedure TW004CC900_1.V6;
begin end;
procedure TW004CC900_1.V7;
begin end;
procedure TW004CC900_1.V8;
begin end;
procedure TW004CC900_1.V9;
begin end;
procedure TW004CC900_1.V10;
begin end;
procedure TW004CC900_1.V11;
begin end;
procedure TW004CC900_1.V12;
begin end;
procedure TW004CC900_1.V13(P0: Integer);
begin end;
procedure TV004CC900.sub_004CC900(A: Integer);
var I1: Integer;
begin
  for I1 := ((FC) - 1) downto 0 do begin
dep_004C49A8(I1).V13(A);
end;
end;
end.
