unit GB0075D024I0;
interface
type
TW0075D024_0 = class;
TV0075D024 = class;
TW0075D024_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: Integer;
end;
TV0075D024 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW0075D024_0;
  Pad1: array[0..119] of Byte;
  F8C: Byte;
  procedure dep_00754F24(P0: Integer);
  procedure sub_0075D024;
end;
implementation
procedure TV0075D024.dep_00754F24(P0: Integer);
begin end;
procedure TV0075D024.sub_0075D024;
var I1: Integer;
begin
  for I1 := ((F10.FC) - 1) downto 0 do begin
dep_00754F24(I1);
end;
  F8C := 0;
end;
end.
