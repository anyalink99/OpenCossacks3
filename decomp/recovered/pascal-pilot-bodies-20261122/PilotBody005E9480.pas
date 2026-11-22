unit PilotBody005E9480;
interface
function sub_005E9480(Frame: PChar): Boolean; cdecl;
implementation
function sub_005E9480(Frame: PChar): Boolean; cdecl;
begin
  Result := (Ord(Frame[-9]) and $4) <> 0;
end;
end.
