library Carrier2;

uses
  OSWCrossPlatform;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := @ShowHtmlURL;
  end;
end;

exports
  Keep;

begin
end.
