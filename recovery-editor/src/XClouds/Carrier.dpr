library Carrier;

uses
  XClouds;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXCloudItem;
    1: Result := TXCloudsCollection;
    2: Result := TXCloud;
    3: Result := TXCloudsBlock;
    4: Result := @TXCloudItem.SaveToStruct;
    5: Result := @TXCloudsCollection.SaveToFile;
    6: Result := @TXCloudsCollection.SaveToStream;
    7: Result := @TXCloudsBlock.SaveToFile;
    8: Result := @TXCloudsBlock.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
