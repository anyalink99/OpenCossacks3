library Carrier;

uses
  XLODActorLibrary;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXLODActorLibrary;
    1: Result := @TXLODActorLibrary.SaveToFile;
    2: Result := @TXLODActorLibrary.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
