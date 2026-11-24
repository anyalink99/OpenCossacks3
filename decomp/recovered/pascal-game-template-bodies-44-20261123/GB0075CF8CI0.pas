unit GB0075CF8CI0;
interface
type
TW0075CF8C_0 = class;
TV0075CF8C = class;
TW0075CF8C_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV0075CF8C = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: TW0075CF8C_0;
  Pad1: array[0..125] of Byte;
  F8A: Byte;
  procedure dep_00754EC4(P0: Integer);
  procedure sub_0075CF8C;
end;
implementation
procedure TV0075CF8C.dep_00754EC4(P0: Integer);
begin end;
procedure TV0075CF8C.sub_0075CF8C;
var I1: Integer;
begin
  for I1 := ((F8.FC) - 1) downto 0 do begin
dep_00754EC4(I1);
end;
  F8A := 0;
end;
end.
