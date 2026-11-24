unit GB005D9E14I0;
interface
type
TW005D9E14_0 = class;
TV005D9E14 = class;
TW005D9E14_2 = class;
TW005D9E14_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
  function dep_0089DF30(P0: Integer): TW005D9E14_2;
end;
TV005D9E14 = class(TObject)
  Pad0: array[0..179] of Byte;
  FB8: Integer;
  Pad1: array[0..3] of Byte;
  FC0: TW005D9E14_0;
  procedure sub_005D9E14;
end;
TW005D9E14_2 = class(TObject)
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
implementation
function TW005D9E14_0.dep_0089DF30(P0: Integer): TW005D9E14_2;
begin Result := nil; end;
procedure TW005D9E14_2.V0;
begin end;
procedure TW005D9E14_2.V1;
begin end;
procedure TW005D9E14_2.V2;
begin end;
procedure TW005D9E14_2.V3;
begin end;
procedure TW005D9E14_2.V4;
begin end;
procedure TW005D9E14_2.V5;
begin end;
procedure TW005D9E14_2.V6;
begin end;
procedure TW005D9E14_2.V7;
begin end;
procedure TW005D9E14_2.V8;
begin end;
procedure TW005D9E14_2.V9;
begin end;
procedure TW005D9E14_2.V10;
begin end;
procedure TW005D9E14_2.V11;
begin end;
procedure TW005D9E14_2.V12;
begin end;
procedure TW005D9E14_2.V13;
begin end;
procedure TW005D9E14_2.V14;
begin end;
procedure TW005D9E14_2.V15;
begin end;
procedure TW005D9E14_2.V16;
begin end;
procedure TW005D9E14_2.V17;
begin end;
procedure TW005D9E14_2.V18;
begin end;
procedure TV005D9E14.sub_005D9E14;
var I1: Integer;
begin
  for I1 := 0 to ((FC0.FC) - 1) do begin
FC0.dep_0089DF30(I1).V18;
end;
  FB8 := 0;
end;
end.
