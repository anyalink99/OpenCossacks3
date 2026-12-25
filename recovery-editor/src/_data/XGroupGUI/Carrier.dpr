library Carrier;

uses
  XGroupGUI;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TXGroupHUDItem;
    1: Result := TXGroupHUDCollection;
    2: Result := TypeInfo(TXGroupHUDItem);
    3: Result := TypeInfo(TXGroupHUDCollection);
  end;
end;

exports
  Keep;

begin
end.
