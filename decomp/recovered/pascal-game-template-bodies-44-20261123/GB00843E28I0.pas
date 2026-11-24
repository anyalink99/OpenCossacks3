unit GB00843E28I0;
interface
type
TW00843E28_0 = class;
TV00843E28 = class;
TW00843E28_2 = class;
TW00843E28_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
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
end;
TV00843E28 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW00843E28_0;
  function dep_00843E04(P0: Integer): TW00843E28_2;
  procedure sub_00843E28;
end;
TW00843E28_2 = class(TObject)

end;
implementation
procedure TW00843E28_0.V0;
begin end;
procedure TW00843E28_0.V1;
begin end;
procedure TW00843E28_0.V2;
begin end;
procedure TW00843E28_0.V3;
begin end;
procedure TW00843E28_0.V4;
begin end;
procedure TW00843E28_0.V5;
begin end;
procedure TW00843E28_0.V6;
begin end;
procedure TW00843E28_0.V7;
begin end;
procedure TW00843E28_0.V8;
begin end;
procedure TW00843E28_0.V9;
begin end;
procedure TW00843E28_0.V10;
begin end;
procedure TW00843E28_0.V11;
begin end;
procedure TW00843E28_0.V12;
begin end;
procedure TW00843E28_0.V13;
begin end;
procedure TW00843E28_0.V14;
begin end;
procedure TW00843E28_0.V15;
begin end;
procedure TW00843E28_0.V16;
begin end;
procedure TW00843E28_0.V17;
begin end;
procedure TW00843E28_0.V18;
begin end;
function TV00843E28.dep_00843E04(P0: Integer): TW00843E28_2;
begin Result := nil; end;
procedure TV00843E28.sub_00843E28;
var I1: Integer;
begin
  for I1 := 0 to ((FC.FC) - 1) do begin
dep_00843E04(I1).Destroy;
end;
  FC.V18;
end;
end.
