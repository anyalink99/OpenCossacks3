unit GB006D7F94;
interface
type
TV006D7F94 = class;
TV006D7F94 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Boolean;
  function dep_004CC5C8: Integer;
  procedure dep_006D6514;
  procedure sub_006D7F94;
end;
implementation
function TV006D7F94.dep_004CC5C8: Integer;
begin Result := 0; end;
procedure TV006D7F94.dep_006D6514;
begin end;
procedure TV006D7F94.sub_006D7F94;
begin
  if dep_004CC5C8 = 0 then Exit;
  if not F14 then Exit;
  dep_006D6514;
end;
end.
