unit GB004E6558;
interface
type
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Pointer;
end;
TL = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00425DE4(I: Integer): TI;
end;
TC004305D0 = class(TObject)
  class procedure dep_00435244(P: Pointer);
end;
TX = class(TObject)
  procedure sub_004E6558(P: Pointer);
end;
var
  dep_00902EB0: TL;
implementation
function TL.dep_00425DDC: Integer; begin Result := 0; end;
function TL.dep_00425DE4(I: Integer): TI; begin Result := nil; end;
class procedure TC004305D0.dep_00435244(P: Pointer); begin end;
procedure TX.sub_004E6558(P: Pointer);
var I: Integer;
begin
  for I := dep_00902EB0.dep_00425DDC - 1 downto 0 do
    with dep_00902EB0.dep_00425DE4(I) do
      if FC = P then Free;
  TC004305D0.dep_00435244(P);
end;
end.
