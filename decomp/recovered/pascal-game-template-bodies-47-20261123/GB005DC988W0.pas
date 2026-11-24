unit GB005DC988W0;
interface
type
TW005DC988_0 = class;
TV005DC988 = class;
TW005DC988_0 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
end;
TV005DC988 = class(TObject)
  Pad0: array[0..7] of Byte;
  FC: AnsiString;
  F10: AnsiString;
  procedure sub_005DC988(A: TW005DC988_0);
end;
TC005DC7D4 = class(TW005DC988_0) end;
implementation
procedure TV005DC988.sub_005DC988(A: TW005DC988_0);
begin
  if not (A is TC005DC7D4) then Exit;
with TW005DC988_0(A) do begin
  Self.FC := FC;
  Self.F10 := F10;
end;
end;
end.
