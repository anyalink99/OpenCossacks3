unit GB0078D5C8;
interface
type
TR48 = record A: array[0..11] of Integer; end;
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TR48;
  F3C: TR48;
end;
TX = class(TObject)
  function dep_0078A374: Integer;
  function dep_0078A03C(I: Integer): TI;
  procedure sub_0078D5C8;
end;
implementation
function TX.dep_0078A374: Integer; begin Result := 0; end;
function TX.dep_0078A03C(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_0078D5C8;
var I: Integer;
begin
  for I := 0 to dep_0078A374 - 1 do
    dep_0078A03C(I).F3C := dep_0078A03C(I).FC;
end;
end.
