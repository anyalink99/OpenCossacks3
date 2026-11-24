unit GB004F9300I0;
interface
type
TW004F9300_0 = class;
TV004F9300 = class;
TW004F9300_2 = class;
TW004F9300_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_00509074(P0: Integer): TW004F9300_2;
end;
TV004F9300 = class(TObject)
  Pad0: array[0..59] of Byte;
  F40: TW004F9300_0;
  procedure sub_004F9300;
end;
TW004F9300_2 = class(TObject)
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
  procedure V13; virtual;
  procedure V14; virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
  procedure V18; virtual;
  procedure V19; virtual;
  procedure V20; virtual;
  procedure V21; virtual;
end;
implementation
function TW004F9300_0.dep_00509074(P0: Integer): TW004F9300_2;
begin Result := nil; end;
procedure TW004F9300_2.V0;
begin end;
procedure TW004F9300_2.V1;
begin end;
procedure TW004F9300_2.V2;
begin end;
procedure TW004F9300_2.V3;
begin end;
procedure TW004F9300_2.V4;
begin end;
procedure TW004F9300_2.V5;
begin end;
procedure TW004F9300_2.V6;
begin end;
procedure TW004F9300_2.V7;
begin end;
procedure TW004F9300_2.V8;
begin end;
procedure TW004F9300_2.V9;
begin end;
procedure TW004F9300_2.V10;
begin end;
procedure TW004F9300_2.V11;
begin end;
procedure TW004F9300_2.V12;
begin end;
procedure TW004F9300_2.V13;
begin end;
procedure TW004F9300_2.V14;
begin end;
procedure TW004F9300_2.V15;
begin end;
procedure TW004F9300_2.V16;
begin end;
procedure TW004F9300_2.V17;
begin end;
procedure TW004F9300_2.V18;
begin end;
procedure TW004F9300_2.V19;
begin end;
procedure TW004F9300_2.V20;
begin end;
procedure TW004F9300_2.V21;
begin end;
procedure TV004F9300.sub_004F9300;
var I1: Integer;
begin
  for I1 := ((F40.FC) - 1) downto 0 do begin
F40.dep_00509074(I1).V21;
end;
end;
end.
