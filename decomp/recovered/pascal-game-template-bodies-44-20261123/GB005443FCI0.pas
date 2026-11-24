unit GB005443FCI0;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TV005443FC = class;
TW005443FC_1 = class;
TV005443FC = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
  FC: Integer;
  procedure dep_0089DE54(P0: Integer);
  procedure sub_005443FC;
end;
TW005443FC_1 = class(TObject)

end;
implementation
procedure TV005443FC.dep_0089DE54(P0: Integer);
begin end;
procedure TV005443FC.sub_005443FC;
var I1: Integer;
begin
  for I1 := ((FC) - 1) downto 0 do begin
if Pointer(TW005443FC_1(PA4(F8)^[I1])) <> nil then begin
TW005443FC_1(PA4(F8)^[I1]).Free;
end;
dep_0089DE54(I1);
end;
end;
end.
