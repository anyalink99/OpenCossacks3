unit GB005F6D94;
interface
type
TC005F67AC = class(TObject)
end;
TX = class(TObject)
  Pad0: array[0..$58-5] of Byte;
  F58: TObject;
  function sub_005F6D94: TC005F67AC;
end;
implementation
function TX.sub_005F6D94: TC005F67AC;
begin
  if F58 is TC005F67AC then Result := TC005F67AC(F58) else Result := nil;
end;
end.
