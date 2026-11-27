unit GB004EF42C;
interface
type
TX = class(TObject)
  Pad0: array[0..63] of Byte;
  F44: Pointer;
  function sub_004EF42C: Boolean;
end;
implementation
function TX.sub_004EF42C: Boolean;
begin
  Result := not (F44 <> nil);
end;
end.
