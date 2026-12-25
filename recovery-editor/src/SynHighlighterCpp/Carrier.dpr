library Carrier;

uses
  SynHighlighterCpp;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := TSynCppSyn;
end;

exports
  Keep;

begin
end.
