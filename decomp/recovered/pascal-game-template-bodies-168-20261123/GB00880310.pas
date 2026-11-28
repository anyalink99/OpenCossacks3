unit GB00880310;
interface
type
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: Single;
  function sub_00880310: Boolean;
end;
implementation
function TX.sub_00880310: Boolean;
begin
  Result := F24 <> 1.0;
end;
end.
