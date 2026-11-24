unit GB008254E8I0;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW008254E8_0 = class;
TV008254E8 = class;
TW008254E8_2 = class;
TW008254E8_3 = class;
TW008254E8_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TV008254E8 = class(TObject)
  Pad0: array[0..191] of Byte;
  FC4: TW008254E8_0;
  procedure sub_008254E8(A: Integer);
end;
TW008254E8_2 = class(TObject)
  Pad0: array[0..95] of Byte;
  F64: Boolean;
end;
TW008254E8_3 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW008254E8_2;
end;
procedure dep_0081F680(P0: TObject; P1: Integer);
implementation
procedure dep_0081F680(P0: TObject; P1: Integer);
begin end;
procedure TV008254E8.sub_008254E8(A: Integer);
var I1: Integer;
begin
  for I1 := ((FC4.FC) - 1) downto 0 do begin
if TW008254E8_3(PA4(FC4.F8)^[I1]).FC.F64 then begin
dep_0081F680(TW008254E8_3(PA4(FC4.F8)^[I1]), A);
end;
end;
end;
end.
