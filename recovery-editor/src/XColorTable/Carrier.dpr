library Carrier;

uses
  XColorTable;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXColorTableItem;
    1: Result := TXStaticColorTables;
    2: Result := TXColorTable;
    3: Result := TXColorTableInterface;
    4: Result := @VectorAsString;
    5: Result := @VectorAsString2;
    6: Result := @CvTOCv4b;
    7: Result := @TXColorTableItem.AsString;
    8: Result := @TXColorTableItem.SaveToStruct;
    9: Result := @TXStaticColorTables.SaveToStruct;
    10: Result := @TXStaticColorTables.Delete;
    11: Result := @TXColorTable.SaveToFile;
    12: Result := @TXColorTableInterface.SaveToFile;
    13: Result := @TXColorTableInterface.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
