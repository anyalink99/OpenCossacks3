library Carrier;

uses
  XTrackNode;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXTrackNode;
    1: Result := TXTrackNodeList;
    2: Result := TXTrackNodeSet;
    3: Result := TXDecalTrackNode;
    4: Result := TXDecalTrackNodeList;
    5: Result := TXRiverKeyPoint;
    6: Result := TXRiverKeyPointsList;
    7: Result := @TXTrackNode.LoadFromStruct;
    8: Result := @TXTrackNode.SaveToStruct;
    9: Result := @TXTrackNodeList.MergeTrackNodes;
    10: Result := @TXRiverKeyPoint.GetNeighbourNode;
    11: Result := @TXRiverKeyPoint.LoadFromStruct;
    12: Result := @TXRiverKeyPoint.SaveToStruct;
    13: Result := @TXRiverKeyPointsList.GetRiverKeyPoint;
    14: Result := @TXRiverKeyPointsList.AddRiverKeyPoint;
    15: Result := @TXRiverKeyPointsList.LoadFromFile;
    16: Result := @TXRiverKeyPointsList.LoadFromStream;
    17: Result := @TXRiverKeyPointsList.SaveToFile;
    18: Result := @TXRiverKeyPointsList.SaveToStream;
    19: Result := @TXTrackNodeList.FindNeighbourNodesByNames;
  end;
end;

exports
  Keep;

begin
end.
