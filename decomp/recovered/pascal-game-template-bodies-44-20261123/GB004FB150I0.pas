unit GB004FB150I0;
interface
type
TV004FB150 = class;
TW004FB150_1 = class;
TV004FB150 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_004FB2F0(P0: Integer): TW004FB150_1;
  procedure sub_004FB150;
end;
TW004FB150_1 = class(TObject)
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
end;
implementation
function TV004FB150.dep_004FB2F0(P0: Integer): TW004FB150_1;
begin Result := nil; end;
procedure TW004FB150_1.V0;
begin end;
procedure TW004FB150_1.V1;
begin end;
procedure TW004FB150_1.V2;
begin end;
procedure TW004FB150_1.V3;
begin end;
procedure TW004FB150_1.V4;
begin end;
procedure TW004FB150_1.V5;
begin end;
procedure TW004FB150_1.V6;
begin end;
procedure TW004FB150_1.V7;
begin end;
procedure TW004FB150_1.V8;
begin end;
procedure TW004FB150_1.V9;
begin end;
procedure TW004FB150_1.V10;
begin end;
procedure TW004FB150_1.V11;
begin end;
procedure TW004FB150_1.V12;
begin end;
procedure TW004FB150_1.V13;
begin end;
procedure TW004FB150_1.V14;
begin end;
procedure TW004FB150_1.V15;
begin end;
procedure TW004FB150_1.V16;
begin end;
procedure TW004FB150_1.V17;
begin end;
procedure TV004FB150.sub_004FB150;
var I1: Integer;
begin
  for I1 := 0 to ((FC) - 1) do begin
dep_004FB2F0(I1).V17;
end;
end;
end.
