unit GB0075CFD8I0;
interface
type
TW0075CFD8_0 = class;
TV0075CFD8 = class;
TW0075CFD8_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV0075CFD8 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: TW0075CFD8_0;
  Pad1: array[0..122] of Byte;
  F8B: Byte;
  procedure dep_00754EF4(P0: Integer);
  procedure sub_0075CFD8;
end;
implementation
procedure TV0075CFD8.dep_00754EF4(P0: Integer);
begin end;
procedure TV0075CFD8.sub_0075CFD8;
var I1: Integer;
begin
  for I1 := ((FC.FC) - 1) downto 0 do begin
dep_00754EF4(I1);
end;
  F8B := 0;
end;
end.
