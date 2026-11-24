unit GB0084427CI0;
interface
type
TW0084427C_0 = class;
TV0084427C = class;
TW0084427C_2 = class;
TW0084427C_0 = class(TObject)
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
TV0084427C = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0084427C_0;
  function dep_00844258(P0: Integer): TW0084427C_2;
  procedure sub_0084427C;
end;
TW0084427C_2 = class(TObject)

end;
implementation
procedure TW0084427C_0.V0;
begin end;
procedure TW0084427C_0.V1;
begin end;
procedure TW0084427C_0.V2;
begin end;
procedure TW0084427C_0.V3;
begin end;
procedure TW0084427C_0.V4;
begin end;
procedure TW0084427C_0.V5;
begin end;
procedure TW0084427C_0.V6;
begin end;
procedure TW0084427C_0.V7;
begin end;
procedure TW0084427C_0.V8;
begin end;
procedure TW0084427C_0.V9;
begin end;
procedure TW0084427C_0.V10;
begin end;
procedure TW0084427C_0.V11;
begin end;
procedure TW0084427C_0.V12;
begin end;
procedure TW0084427C_0.V13;
begin end;
procedure TW0084427C_0.V14;
begin end;
procedure TW0084427C_0.V15;
begin end;
procedure TW0084427C_0.V16;
begin end;
procedure TW0084427C_0.V17;
begin end;
procedure TW0084427C_0.V18;
begin end;
function TV0084427C.dep_00844258(P0: Integer): TW0084427C_2;
begin Result := nil; end;
procedure TV0084427C.sub_0084427C;
var I1: Integer;
begin
  for I1 := 0 to ((FC.FC) - 1) do begin
dep_00844258(I1).Destroy;
end;
  FC.V18;
end;
end.
