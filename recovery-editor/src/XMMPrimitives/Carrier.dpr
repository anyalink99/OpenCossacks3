library Carrier;

uses
  XMMPrimitives;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXMMPrimitiveItem;
    1: Result := TXMMPrimitiveCollection;
    2: Result := @TXMMPrimitiveItem.SaveToStruct;
    3: Result := @TXMMPrimitiveCollection.SaveToStruct;
    4: Result := @TXMMPrimitiveCollection.SetImageFile;
  end;
end;

exports
  Keep;

begin
end.
