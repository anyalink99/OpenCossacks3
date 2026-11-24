unit GB005BB2C4;
interface
type TD00404544 = class(TObject) constructor dep_00404544; end; TD00404544C = class of TD00404544;
type
TV005BB2C4 = class;
TW005BB2C4_1 = class;
TW005BB2C4_2 = class;
TV005BB2C4 = class(TObject)
  Pad0: array[0..8] of Byte;
  FD: Boolean;
  Pad1: array[0..49] of Byte;
  F40: TW005BB2C4_2;
  procedure sub_005BB2C4(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
TW005BB2C4_1 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Integer;
end;
TW005BB2C4_2 = class(TObject)
  procedure dep_0089DD90(P0: TObject);
end;
var dep_005B4BF0: TD00404544C;
implementation
constructor TD00404544.dep_00404544;
begin end;
procedure TW005BB2C4_2.dep_0089DD90(P0: TObject);
begin end;
procedure TV005BB2C4.sub_005BB2C4(A: Integer; B: Integer; S0: Integer; S1: Integer);
var T0: TW005BB2C4_1;
begin
  if FD then Exit;
  T0 := TW005BB2C4_1(dep_005B4BF0.dep_00404544);
  T0.F4 := B;
  T0.F8 := S0;
  T0.FC := S1;
  T0.F10 := A;
  F40.dep_0089DD90(T0);
end;
end.
