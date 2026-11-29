unit GB0051323C;
// sym: TX.sub_0051323C
interface
type
TR18 = packed record A: array[0..17] of Byte; end;
TX = class(TObject)
  F4, F8, FC: Integer;
  F10: TR18;
  Pad: array[$22..$2B] of Byte;
  F2C: array of Byte;
  function dep_004C3DA0: TX;
  function sub_0051323C: TX;
end;
implementation
function TX.dep_004C3DA0: TX; begin Result := nil; end;
function TX.sub_0051323C: TX;
begin
  Result := dep_004C3DA0;
  if Result <> nil then
    with TX(Pointer(Result)) do begin
      F10 := Self.F10;
      F2C := Copy(Self.F2C);
    end;
end;
end.
