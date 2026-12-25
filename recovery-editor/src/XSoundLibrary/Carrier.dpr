library Carrier;

uses
  XSoundLibrary;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXSoundLibrary;
    1: Result := TXSoundLibraryItem;
    2: Result := TXSoundLibraryCollection;
    3: Result := @TXSoundLibrary.SaveToFile;
    4: Result := @TXSoundLibrary.SaveToStream;
    5: Result := @TXSoundLibraryCollection.SaveToFile;
    6: Result := @TXSoundLibraryCollection.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
