unit GB006F4168;
interface
var
  dep_00905124: Word;
  { identifier not evidenced; value, type and placement proved by the compile (owner decision Q-DATA9-1).
    The Steam wrapper library name, released by the unit finalization. }
  SteamWrapLibName: AnsiString = 'steamwrap.dll';
procedure dep_006F3370;
procedure sub_006F4168;
implementation
procedure dep_006F3370; begin end;
procedure sub_006F4168; begin end;
initialization
finalization
  dep_006F3370;
  Set8087CW(dep_00905124);
end.
