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
    7: Result := TypeInfo(TXTrackNodeList);
    8: Result := TypeInfo(TXTrackNodeSet);
    9: Result := TypeInfo(TXDecalTrackNodeList);
    10: Result := TypeInfo(TXRiverKeyPointsList);
  end;
end;

exports
  Keep;

begin
end.
