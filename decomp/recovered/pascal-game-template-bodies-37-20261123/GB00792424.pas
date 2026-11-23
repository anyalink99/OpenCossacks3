unit GB00792424;
interface
type
TV00792424 = class;
TW00792424_1 = class;
TV00792424 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  F1D: Byte;
  procedure sub_00792424(A: TW00792424_1);
end;
TW00792424_1 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
  F14: Integer;
  F18: Integer;
  F1C: Byte;
  F1D: Byte;
end;
implementation
procedure TV00792424.sub_00792424(A: TW00792424_1);
begin
  F4 := A.F4;
  F8 := A.F8;
  FC := A.FC;
  F10 := A.F10;
  F14 := A.F14;
  F18 := A.F18;
  F1C := A.F1C;
  F1D := A.F1D;
end;
end.
