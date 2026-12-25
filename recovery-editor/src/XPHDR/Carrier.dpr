library Carrier;

uses
  XPHDR;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXPHDR;
    1: Result := TXPHDRItem;
    2: Result := TXPHDRCollection;
    3: Result := @TXPHDR.ReloadShaderLib;
    4: Result := @TXPHDRItem.ToParserStruct;
    5: Result := @TXPHDRCollection.Count;
    6: Result := @TXPHDRCollection.Delete;
    7: Result := @TXPHDRCollection.ResetShaders;
    8: Result := @TXPHDRCollection.GetIndexed;
    9: Result := @TXPHDRCollection.SaveToFile;
  end;
end;

exports
  Keep;

begin
end.
