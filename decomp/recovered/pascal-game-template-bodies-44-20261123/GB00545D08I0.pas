unit GB00545D08I0;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TW00545D08_0 = class;
TV00545D08 = class;
TW00545D08_2 = class;
TW00545D08_3 = class;
TW00545D08_0 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
end;
TV00545D08 = class(TObject)
  F4: TW00545D08_0;
  procedure sub_00545D08;
end;
TW00545D08_2 = class(TObject)
  F4: TW00545D08_3;
end;
TW00545D08_3 = class(TObject)
  procedure dep_0089E0F0(P0: Integer);
end;
implementation
procedure TW00545D08_3.dep_0089E0F0(P0: Integer);
begin end;
procedure TV00545D08.sub_00545D08;
var I1: Integer;
begin
  for I1 := ((F4.FC) - 1) downto 0 do begin
TW00545D08_2(PA4(F4.F8)^[I1]).F4.dep_0089E0F0(0);
end;
end;
end.
