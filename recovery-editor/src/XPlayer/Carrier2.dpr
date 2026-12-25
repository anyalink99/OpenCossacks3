library Carrier2;

uses
  XPlayer;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := @TXPlayers.SetPlayerSTOStrings;
    1: TXPlayers(nil).SetPlayerSTOStrings(nil);
  end;
end;

exports
  Keep;

begin
end.
