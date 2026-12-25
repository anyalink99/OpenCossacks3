library Carrier;

uses
  XCastleCollection;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXCastleCollection;
    1: Result := @TXCastleCollection.GetCastleByPlayerName;
  end;
end;

exports
  Keep;

begin
end.
