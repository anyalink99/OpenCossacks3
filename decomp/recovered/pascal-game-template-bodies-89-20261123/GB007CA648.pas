unit GB007CA648;
//SYM TX.sub_007CA648
interface
type
TX = class(TObject)
  Pad0: array[0..$C4-5] of Byte;
  FC4: Integer;
  function sub_007CA648: Single;
end;
implementation
function TX.sub_007CA648: Single;
var L: Integer; S: Single absolute L;
begin
  L := FC4;
  L := L and Integer($FFFFFF00);
  Result := S;
end;
end.
