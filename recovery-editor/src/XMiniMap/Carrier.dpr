library Carrier;

uses
  XMiniMap;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXMiniMap;
    1: Result := @TXMiniMap.SaveToFile;
    2: Result := @TXMiniMap.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
