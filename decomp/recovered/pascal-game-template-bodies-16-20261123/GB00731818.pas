unit GB00731818;
interface
type
TV00731818 = class;
TV00731818 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  procedure dep_00731498;
  procedure dep_0073161C;
  procedure dep_007316D4;
  procedure dep_00731750;
  function dep_00425DDC: Integer;
  procedure dep_00731388(P0: Integer);
  procedure sub_00731818;
end;
implementation
procedure TV00731818.dep_00731498;
begin end;
procedure TV00731818.dep_0073161C;
begin end;
procedure TV00731818.dep_007316D4;
begin end;
procedure TV00731818.dep_00731750;
begin end;
function TV00731818.dep_00425DDC: Integer;
begin Result := 0; end;
procedure TV00731818.dep_00731388(P0: Integer);
begin end;
procedure TV00731818.sub_00731818;
begin
  dep_00731498;
  dep_0073161C;
  dep_007316D4;
  dep_00731750;
  if F1C >= 0 then Exit;
  if dep_00425DDC <= 0 then Exit;
  dep_00731388(0);
end;
end.
