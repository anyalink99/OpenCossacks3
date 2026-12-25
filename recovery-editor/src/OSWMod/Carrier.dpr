library Carrier;

uses
  OSWMod;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWModLib;
    1: Result := TOSWModLibrary;
    2: Result := TOSWModDat;
    3: Result := @TOSWModLibrary.Update;
  end;
end;

exports
  Keep;

begin
end.
