unit GB007425E0;
interface
type
TV007425E0 = class;
TV007425E0 = class(TObject)
  Pad0: array[0..287] of Byte;
  F124: Integer;
  function dep_007406D0: Integer;
  procedure sub_007425E0;
end;
procedure dep_0076FEFC(P0: Integer);
implementation
function TV007425E0.dep_007406D0: Integer;
begin Result := 0; end;
procedure dep_0076FEFC(P0: Integer);
begin end;
procedure TV007425E0.sub_007425E0;
begin
  F124 := (F124 + 1);
  if F124 <> 1 then Exit;
  dep_0076FEFC(dep_007406D0);
end;
end.
