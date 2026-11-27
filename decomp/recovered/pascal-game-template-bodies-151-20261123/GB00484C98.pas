unit GB00484C98;
interface
type
TX = class(TObject)
  Pad0: array[0..$41-5] of Byte;
  F41: Boolean;
  function sub_00484C98: Boolean;
end;
implementation

function TX.sub_00484C98: Boolean;
begin
  Result := not F41;
end;
end.
