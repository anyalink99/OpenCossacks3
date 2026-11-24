unit GB008942F8I0;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW008942F8_0 = class;
TV008942F8 = class;
TW008942F8_2 = class;
TW008942F8_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TV008942F8 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW008942F8_0;
  procedure sub_008942F8(A: Integer; B: Integer);
end;
TW008942F8_2 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Boolean;
end;
procedure dep_00893180(P0: TObject; P1: Integer; P2: Integer);
implementation
procedure dep_00893180(P0: TObject; P1: Integer; P2: Integer);
begin end;
procedure TV008942F8.sub_008942F8(A: Integer; B: Integer);
var I1: Integer;
begin
  for I1 := ((F24.FC) - 1) downto 0 do begin
if not TW008942F8_2(PA4(F24.F8)^[I1]).F14 then begin
dep_00893180(TW008942F8_2(PA4(F24.F8)^[I1]), A, B);
end;
end;
end;
end.
