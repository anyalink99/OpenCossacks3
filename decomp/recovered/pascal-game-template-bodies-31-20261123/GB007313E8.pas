unit GB007313E8;
interface
type
TV007313E8 = class;
TV007313E8 = class(TObject)
  Pad0: array[0..23] of Byte;
  F1C: Integer;
  function dep_00425DDC: Integer;
  function dep_00731360(P0: Integer): Integer;
  function sub_007313E8: Integer;
end;
implementation
function TV007313E8.dep_00425DDC: Integer;
begin Result := 0; end;
function TV007313E8.dep_00731360(P0: Integer): Integer;
begin Result := 0; end;
function TV007313E8.sub_007313E8: Integer;
var L0: Integer;
begin
  L0 := F1C;
  if L0 > -1 then begin
if L0 < dep_00425DDC then begin
Result := dep_00731360(F1C);
Exit;
end;
end;
  Result := 0;
end;
end.
