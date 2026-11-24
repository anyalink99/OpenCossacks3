unit GB0054165CI0;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW0054165C_0 = class;
TV0054165C = class;
TW0054165C_2 = class;
TW0054165C_3 = class;
TW0054165C_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TV0054165C = class(TObject)
  F4: TW0054165C_0;
  procedure sub_0054165C;
end;
TW0054165C_2 = class(TObject)
  F4: TW0054165C_3;
end;
TW0054165C_3 = class(TObject)
  procedure dep_0089E0F0(P0: Integer);
end;
implementation
procedure TW0054165C_3.dep_0089E0F0(P0: Integer);
begin end;
procedure TV0054165C.sub_0054165C;
var I1: Integer;
begin
  for I1 := ((F4.FC) - 1) downto 0 do begin
TW0054165C_2(PA4(F4.F8)^[I1]).F4.dep_0089E0F0(0);
end;
end;
end.
