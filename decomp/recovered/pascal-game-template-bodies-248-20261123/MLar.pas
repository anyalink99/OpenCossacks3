unit MLar;
interface
uses Classes;
type
TOSWPathNode = class(TCollectionItem)
public
  Pad0: array[0..$3C-$0C-1] of Byte;
  FSpeed: Single;
end;
TOSWPathNodes = class(TCollection)
  function dep_00604B34(Index: Integer): TOSWPathNode;
end;
TOSWMovementPath = class(TCollectionItem)
public
  Pad0: array[0..$14-$0C-1] of Byte;
  FNodes: TOSWPathNodes;
  function CanTravel: Boolean;
end;
implementation
function TOSWPathNodes.dep_00604B34(Index: Integer): TOSWPathNode; begin Result := nil; end;
function TOSWMovementPath.CanTravel: Boolean;
var I: Integer;
begin
  Result := True;
  if FNodes.Count < 2 then
  begin
    Result := False;
    Exit;
  end;
  for I := 0 to FNodes.Count - 1 do
    if Abs(FNodes.dep_00604B34(I).FSpeed) < 0.01 then
    begin
      Result := False;
      Break;
    end;
end;
end.
