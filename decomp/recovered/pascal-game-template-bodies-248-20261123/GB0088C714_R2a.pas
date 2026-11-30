unit GB0088C714_R2a;
interface
type
TQ = class(TObject)
  function dep_0088C240: Double;
end;
TX = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: TQ;
  function M: Single;
end;
implementation
function TQ.dep_0088C240: Double; begin Result := 0; end;
function TX.M: Single;
begin
  Result := F88.dep_0088C240;
end;
end.
