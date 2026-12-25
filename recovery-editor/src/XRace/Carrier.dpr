library Carrier;

uses
  XRace;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXRace;
    1: Result := TXRaces;
    2: Result := @TXRaces.DeleteRace;
    3: Result := @TXRaces.ClearRaces;
    4: Result := @TXRaces.CountOfRaces;
    5: Result := @TXRaces.SaveToFile;
    6: Result := @TXRaces.SaveToStream;
  end;
end;

exports
  Keep;

begin
end.
