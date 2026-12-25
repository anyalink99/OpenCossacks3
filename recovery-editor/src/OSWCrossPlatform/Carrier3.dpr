library Carrier3;

uses
  OSWCrossPlatform;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := @Int64ToKStringFormatted;
  end;
end;

exports
  Keep;

begin
end.
