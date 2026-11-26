unit GB0086914C;
interface
type
TX = class(TObject)
  Pad0: array[0..$CC-5] of Byte;
  FCC: Pointer;
  FD0: Single;
  function sub_0086914C: Boolean;
end;
implementation
function TX.sub_0086914C: Boolean;
begin
  Result := (FCC <> nil) and (FD0 > 0);
end;
end.
