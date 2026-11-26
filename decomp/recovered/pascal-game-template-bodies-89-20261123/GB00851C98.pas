unit GB00851C98;
interface
type
TA = class(TObject)
  Pad0: array[0..$80-5] of Byte;
  F80: Single;
  F84: Single;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TA;
  function sub_00851C98: Single;
end;
implementation
function TX.sub_00851C98: Single;
begin
  if FC <> nil then Result := FC.F84 else Result := 1;
end;
end.
