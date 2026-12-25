library Carrier;

uses
  OSWWindowsFont;

function Keep(Index: Integer): Pointer; stdcall;
begin
  Result := nil;
  case Index of
    0: Result := TOSWWindowsBitmapFont;
    1: Result := @TOSWWindowsBitmapFont.LoadWindowsFont;
    2: Result := @TOSWWindowsBitmapFont.BeginGen;
    3: Result := @TOSWWindowsBitmapFont.EndGen;
  end;
end;

exports
  Keep;

begin
end.
