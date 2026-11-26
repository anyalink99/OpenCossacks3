unit GB007FFB14;
interface
type
TX = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: Single;
  function sub_007FFB14: Boolean;
end;
implementation
function TX.sub_007FFB14: Boolean;
begin
  Result := Abs(FB8 - 3.395) > 0.0001;
end;
end.
