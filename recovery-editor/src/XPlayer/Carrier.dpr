library Carrier;

uses
  XPlayer;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXArmy;
    1: Result := TXArmies;
    2: Result := TXTargetInfo;
    3: Result := TXPlayers;
    4: Result := TXPlayer;
    5: Result := TXProgressSection;
    6: Result := TXProgressPartition;
    7: Result := TXProgressPlayers;
    8: TXPlayers(nil).SetPlayerSTOStrings(nil);
  end;
end;

exports
  Keep;

begin
end.
