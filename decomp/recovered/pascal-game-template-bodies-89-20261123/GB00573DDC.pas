unit GB00573DDC;
interface
type
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Pointer;
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Pointer;
  function dep_00425DDC: Integer;
  function dep_00573D24(I: Integer): TI;
  procedure sub_00573DDC(V: Pointer);
end;
implementation
function TX.dep_00425DDC: Integer; begin Result := 0; end;
function TX.dep_00573D24(I: Integer): TI; begin Result := nil; end;
procedure TX.sub_00573DDC(V: Pointer);
var I: Integer;
begin
  F1C := V;
  for I := 0 to dep_00425DDC - 1 do
    dep_00573D24(I).FC := nil;
end;
end.
