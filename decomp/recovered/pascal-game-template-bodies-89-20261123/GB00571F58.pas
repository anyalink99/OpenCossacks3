unit GB00571F58;
interface
type
TC00422C80 = class(TObject)
  F4: TObject;
end;
TX = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: TObject;
  function sub_00571F58: TObject;
end;
implementation
function TX.sub_00571F58: TObject;
begin
  if (F10 <> nil) and (F10 is TC00422C80) then Result := TC00422C80(F10).F4
  else Result := nil;
end;
end.
