unit GB005BBD30;
interface
var
  dep_00904368: Integer;
  dep_0090436C: Integer;
  V: Int64 absolute dep_00904368;
function dep_00891638(var X: Int64): Boolean;
procedure sub_005BBD30;
implementation
function dep_00891638(var X: Int64): Boolean; begin Result := False; end;
procedure sub_005BBD30;
begin end;
initialization
  if not dep_00891638(V) then
    V := 1;
finalization
  dep_0090436C := 0;
end.
