unit GB0058829C;
interface
type
TA = class(TObject)
  procedure dep_00585AF4;
end;
TB = class(TObject)
  procedure dep_00585974;
end;
TX = class(TObject)
  F4: array[0..11] of TA;
  Pad0: array[0..$38-$34-1] of Byte;
  F38: TB;
  procedure sub_0058829C;
end;
implementation
procedure TA.dep_00585AF4; begin end;
procedure TB.dep_00585974; begin end;
procedure TX.sub_0058829C;
var I: Integer;
begin
  for I := 0 to 11 do F4[I].dep_00585AF4;
  F38.dep_00585974;
end;
end.
