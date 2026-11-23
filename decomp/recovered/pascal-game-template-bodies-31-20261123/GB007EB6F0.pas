unit GB007EB6F0;
interface
type
TV007EB6F0 = class;
TV007EB6F0 = class(TObject)
  Pad0: array[0..27] of Byte;
  F20: Integer;
  function dep_00425DDC: Integer;
  function dep_007E9E34(P0: Integer): Integer;
  function sub_007EB6F0: Integer;
end;
implementation
function TV007EB6F0.dep_00425DDC: Integer;
begin Result := 0; end;
function TV007EB6F0.dep_007E9E34(P0: Integer): Integer;
begin Result := 0; end;
function TV007EB6F0.sub_007EB6F0: Integer;
var L0: Integer;
begin
  L0 := F20;
  if L0 >= 0 then begin
if L0 < dep_00425DDC then begin
Result := dep_007E9E34(F20);
Exit;
end;
end;
  Result := 0;
end;
end.
