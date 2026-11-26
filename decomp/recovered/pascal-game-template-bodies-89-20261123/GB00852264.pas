unit GB00852264;
//SYM TX.sub_00852264
interface
type
TA = class(TObject) Pad0: array[0..$14-5] of Byte; F14: Integer; end;
TX = class(TObject)
  F4: Boolean;
  F8: TA;
  function sub_00852264: Single;
end;
implementation
function TX.sub_00852264: Single;
begin
  if not F4 then Result := F8.F14 else Result := 512;
end;
end.
