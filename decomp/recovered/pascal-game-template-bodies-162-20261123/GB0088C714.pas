unit GB0088C714;
interface
type
TQ = class(TObject)
  function dep_0088C240: Single;
end;
TX = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: TQ;
  function M: Single;
end;
implementation
function TQ.dep_0088C240: Single; begin Result := 0; end;
function TX.M: Single;
begin
  repeat
    Result := F88.dep_0088C240;
  until True;
end;
end.
