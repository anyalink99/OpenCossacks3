library Carrier;

uses
  OSWWin32Context;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWWin32Context;
    1: Result := @TrackWindow;
  end;
end;

exports
  Keep;

begin
end.
