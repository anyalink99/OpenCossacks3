unit GB005DF3A8;
interface
type
TX = class(TObject)
  F4: Integer;
  F8: AnsiString;
  FC: AnsiString;
  F10: AnsiString;
  F14: AnsiString;
  procedure sub_005DF3A8(K: Byte; var S: AnsiString);
end;
implementation
procedure TX.sub_005DF3A8(K: Byte; var S: AnsiString);
begin
  S := '';
  case K of
    0: S := F8;
    1: S := FC;
    2: S := F10;
    3: S := F14;
  end;
end;
end.
