unit GB0050B6F8;
interface
type
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: Double;
  Pad1: array[0..$A8-$60-1] of Byte;
  FA8: Double;
  FB0: Double;
  function dep_0050B644: Double;
  procedure sub_0050B6F8;
end;
implementation
function TX.dep_0050B644: Double; begin Result := 0; end;
procedure TX.sub_0050B6F8;
begin
  FA8 := 0;
  FB0 := dep_0050B644;
  F58 := FB0;
end;
end.
