library Carrier;

uses
  XTown;

procedure Touch(P: Pointer);
begin
  TXTownList(P).AddTown(nil);
end;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXTownType;
    1: Result := @TXTownType.LoadFromStruct;
    2: Result := TXTownTypeCollection;
    3: Result := @TXTownTypeCollection.Create;
    4: Result := @TXTownTypeCollection.AddTownType;
    5: Result := @TXTownTypeCollection.LoadFromFile;
    6: Result := @TXTownTypeCollection.LoadFromStream;
    7: Result := @TXTownTypeCollection.AfterLoad;
    8: Result := TXTownChild;
    9: Result := @TXTownChild.Create;
    10: Result := @TXTownChild.LoadFromStruct;
    11: Result := TXTownChildList;
    12: Result := @TXTownChildList.AddTownChild;
    13: Result := @TXTownChildList.LoadFromStruct;
    14: Result := TXTown;
    15: Result := @TXTown.Create;
    16: Result := @TXTown.LoadFromStruct;
    17: Result := TXTownList;
    18: Result := @TXTownList.LoadFromStruct;
    19: Result := TXFraction;
    20: Result := @TXFraction.Create;
    21: Result := @TXFraction.LoadFromStruct;
    22: Result := TXFractionList;
    23: Result := @TXFractionList.AddFraction;
    24: Result := @TXFractionList.LoadFromFile;
    25: Result := @TXFractionList.LoadFromStream;
    26: Result := @TXFractionList.AfterLoad;
    27: Result := @Touch;
  end;
end;

exports
  Keep;

begin
end.
