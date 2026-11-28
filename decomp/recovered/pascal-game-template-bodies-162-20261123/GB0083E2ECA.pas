unit GB0083E2ECA;
interface
type
TBooleanDynArray = array of Boolean;
TX = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: TBooleanDynArray;
  procedure SetCountUseableMeshes(V: Integer);
end;
implementation
procedure TX.SetCountUseableMeshes(V: Integer);
begin
  SetLength(F18, V);
end;
end.
