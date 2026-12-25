library Carrier;

uses
  XLightSourceManager;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXLightSourceManager;
    1: Result := @TXLightSourceManager.Delete;
    2: Result := @TXLightSourceManager.Defragmentation;
    3: Result := @TXLightSourceManager.SaveToFile;
    4: Result := @TXLightSourceManager.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
