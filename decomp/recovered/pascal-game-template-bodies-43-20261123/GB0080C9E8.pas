unit GB0080C9E8;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type
TV0080C9E8 = class;
TW0080C9E8_1 = class;
TW0080C9E8_2 = class;
TV0080C9E8 = class(TObject)
  F4: TW0080C9E8_1;
  function dep_0080CA14: Integer;
  procedure sub_0080C9E8;
end;
TW0080C9E8_1 = class(TObject)
  Pad0: array[0..3] of Byte;
  F8: Integer;
end;
TW0080C9E8_2 = class(TObject)

end;
procedure dep_0080B0CC(P0: TObject);
implementation
function TV0080C9E8.dep_0080CA14: Integer;
begin Result := 0; end;
procedure dep_0080B0CC(P0: TObject);
begin end;
procedure TV0080C9E8.sub_0080C9E8;
var L0: Integer; I1: Integer;
begin
  L0 := dep_0080CA14;
  for I1 := 0 to (L0 - 1) do begin
dep_0080B0CC(TW0080C9E8_2(PA4(F4.F8)^[I1]));
end;
end;
end.
