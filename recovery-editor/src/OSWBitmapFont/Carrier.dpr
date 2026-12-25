library Carrier;

uses
  OSWBitmapFont;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWBitmapFont;
    1: Result := @TOSWBitmapFont.ReleaseFont;
  end;
end;

exports
  Keep;

begin
end.
