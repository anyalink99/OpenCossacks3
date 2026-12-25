library Carrier;

uses
  XLocaleTable;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXLocaleTable;
    1: Result := TXLocaleTableList;
    2: Result := @TXLocaleTable.GetCount;
    3: Result := @TXLocaleTable.SetValueByKey;
    4: Result := @TXLocaleTable.GetKeyByIndex;
    5: Result := @TXLocaleTable.SetKeyByIndex;
    6: Result := @TXLocaleTable.GetValueByIndex;
    7: Result := @TXLocaleTable.SetValueByIndex;
    8: Result := @TXLocaleTable.IndexOfKey;
    9: Result := @TXLocaleTable.Delete;
    10: Result := @TXLocaleTable.Swap;
    11: Result := @TXLocaleTableList.IsValueContainsIncludes;
    12: Result := @TXLocaleTableList.OptimizeTables;
    13: Result := @TXLocaleTableList.SaveToTextFile;
    14: Result := @TXLocaleTableList.ToParserStruct;
  end;
end;

exports
  Keep;

begin
end.
