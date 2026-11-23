unit GB005682C0;
interface
type
TV005682C0 = class;
TV005682C0 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00567E34(P0: Integer): Integer;
  procedure sub_005682C0;
end;
procedure dep_00567E0C(P0: Integer);
implementation
function TV005682C0.dep_00425DDC: Integer;
begin Result := 0; end;
function TV005682C0.dep_00567E34(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00567E0C(P0: Integer);
begin end;
procedure TV005682C0.sub_005682C0;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
dep_00567E0C(dep_00567E34(I1));
end;
end;
end.
