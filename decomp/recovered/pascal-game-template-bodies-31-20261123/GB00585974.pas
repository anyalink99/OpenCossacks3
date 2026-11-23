unit GB00585974;
interface
type
TV00585974 = class;
TV00585974 = class(TObject)
  function dep_00585A24: Integer;
  function dep_005859F0(P0: Integer): Integer;
  procedure sub_00585974;
end;
procedure dep_005848D8(P0: Integer);
implementation
function TV00585974.dep_00585A24: Integer;
begin Result := 0; end;
function TV00585974.dep_005859F0(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_005848D8(P0: Integer);
begin end;
procedure TV00585974.sub_00585974;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00585A24;
  for I1 := 0 to (L0 - 1) do begin
dep_005848D8(dep_005859F0(I1));
end;
end;
end.
