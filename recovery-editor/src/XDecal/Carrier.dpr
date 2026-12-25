library Carrier;

uses
  XDecal;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXDecal;
    1: Result := TXDecalItem;
    2: Result := TXDecalCollection;
    3: Result := TXDecalManager;
    4: Result := @TXDecalItem.SaveToStruct;
    5: Result := @TXDecalCollection.GetDecalItem;
    6: Result := @TXDecalCollection.DeleteDecalItem;
    7: Result := @TXDecalCollection.GetDecalIndex;
    8: Result := @TXDecalCollection.SaveToFile;
    9: Result := @TXDecalCollection.SaveToStream;
    10: TXDecalCollection(nil).GetDecal(0);
  end;
end;

exports
  Keep;

begin
end.
