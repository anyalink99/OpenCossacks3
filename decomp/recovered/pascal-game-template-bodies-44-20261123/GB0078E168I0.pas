unit GB0078E168I0;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TV0078E168 = class;
TW0078E168_1 = class;
TW0078E168_2 = class;
TW0078E168_3 = class;
TV0078E168 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: TW0078E168_2;
  F1C: TW0078E168_1;
  procedure sub_0078E168(A: Integer; B: Integer);
end;
TW0078E168_1 = class(TObject)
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
  procedure V10(P0: Integer); virtual;
  procedure V11; virtual;
  procedure V12; virtual;
  procedure V13; virtual;
  procedure V14(const P0: AnsiString); virtual;
  procedure V15; virtual;
  procedure V16; virtual;
  procedure V17; virtual;
end;
TW0078E168_2 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TW0078E168_3 = class(TObject)

end;
var dep_004229D8: TD00404544C;
function dep_0078D868(P0: TObject): AnsiString;
implementation
constructor TD00404544.dep_00404544;
begin end;
procedure TW0078E168_1.V0;
begin end;
procedure TW0078E168_1.V1;
begin end;
procedure TW0078E168_1.V2;
begin end;
procedure TW0078E168_1.V3;
begin end;
procedure TW0078E168_1.V4;
begin end;
procedure TW0078E168_1.V5;
begin end;
procedure TW0078E168_1.V6;
begin end;
procedure TW0078E168_1.V7;
begin end;
procedure TW0078E168_1.V8;
begin end;
procedure TW0078E168_1.V9;
begin end;
procedure TW0078E168_1.V10(P0: Integer);
begin end;
procedure TW0078E168_1.V11;
begin end;
procedure TW0078E168_1.V12;
begin end;
procedure TW0078E168_1.V13;
begin end;
procedure TW0078E168_1.V14(const P0: AnsiString);
begin end;
procedure TW0078E168_1.V15;
begin end;
procedure TW0078E168_1.V16;
begin end;
procedure TW0078E168_1.V17;
begin end;
function dep_0078D868(P0: TObject): AnsiString;
begin Result := ''; end;
procedure TV0078E168.sub_0078E168(A: Integer; B: Integer);
var I1: Integer;
begin
  if F1C = nil then begin
F1C := TW0078E168_1(dep_004229D8.dep_00404544);
end;
  F1C.V17;
  F1C.V10(F18.FC);
  for I1 := 0 to ((F18.FC) - 1) do begin
F1C.V14(dep_0078D868(TW0078E168_3(PA4(F18.F8)^[I1])));
end;
end;
end.
