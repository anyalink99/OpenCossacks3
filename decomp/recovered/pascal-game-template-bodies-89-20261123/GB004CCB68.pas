unit GB004CCB68;
//SYM TX.sub_004CCB68
interface
type
TA = class(TObject) Pad0: array[0..$14-5] of Byte; F14: Single; end;
TX = class(TObject)
  F4: TA;
  function sub_004CCB68: Single;
end;
implementation
function TX.sub_004CCB68: Single;
begin
  if F4 <> nil then Result := F4.F14 else Result := 1;
end;
end.
