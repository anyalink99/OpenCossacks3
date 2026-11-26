unit GB0058204C;
interface
type
TX = class(TObject)
  Pad0: array[0..$B8-5] of Byte;
  FB8: Single;
  function sub_0058204C: Boolean;
end;
implementation
function TX.sub_0058204C: Boolean;
begin
  Result := FB8 <> 2.0;
end;
end.
