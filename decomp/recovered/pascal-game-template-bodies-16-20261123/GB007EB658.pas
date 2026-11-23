unit GB007EB658;
interface
type
TV007EB658 = class;
TV007EB658 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  Pad1: array[0..3] of Byte;
  F28: Integer;
  function dep_007EB634: Boolean;
  procedure dep_007E9F94(P0: Integer);
  procedure sub_007EB658;
end;
implementation
function TV007EB658.dep_007EB634: Boolean;
begin Result := False; end;
procedure TV007EB658.dep_007E9F94(P0: Integer);
begin end;
procedure TV007EB658.sub_007EB658;
begin
  if not dep_007EB634 then Exit;
  F28 := 1065353216;
  dep_007E9F94(F20);
  F28 := 0;
  F20 := -1;
end;
end.
