library Carrier;

uses
  XMaterialLibraryInterface;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXMaterialLibraryInterface;
    1: Result := TXMaterialLibraryInterfaceCollection;
    2: Result := @TXMaterialLibraryInterface.Remove;
    3: Result := @TXMaterialLibraryInterface.SaveToFile;
    4: Result := @TXMaterialLibraryInterface.SaveToStream;
    5: Result := @TXMaterialLibraryInterfaceCollection.SaveToFile;
    6: Result := @TXMaterialLibraryInterfaceCollection.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
