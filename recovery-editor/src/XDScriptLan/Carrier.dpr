library Carrier;

uses
  XDScriptLan, XDMScript;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := @DScriptLanPublicServerEnter;
  end;
end;

exports
  Keep;

begin
end.
