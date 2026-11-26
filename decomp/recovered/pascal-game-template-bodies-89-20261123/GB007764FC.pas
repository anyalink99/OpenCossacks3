unit GB007764FC;
interface
type
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Single;
  Pad1: array[0..$40-$34-1] of Byte;
  F40: Integer;
  function sub_007764FC: Boolean;
end;
implementation
function TX.sub_007764FC: Boolean;
begin
  Result := (F40 > 0) and (F30 > 0);
end;
end.
