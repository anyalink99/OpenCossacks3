unit GB005DF6A0;
interface
type
TV005DF6A0 = class;
TV005DF6A0 = class(TObject)
  function dep_005DF6C8: Integer;
  procedure dep_005DF66C(P0: Integer);
  procedure sub_005DF6A0;
end;
implementation
function TV005DF6A0.dep_005DF6C8: Integer;
begin Result := 0; end;
procedure TV005DF6A0.dep_005DF66C(P0: Integer);
begin end;
procedure TV005DF6A0.sub_005DF6A0;
var L0: Integer; I1: Integer;
begin
  L0 := dep_005DF6C8;
  for I1 := (L0 - 1) downto 0 do begin
dep_005DF66C(I1);
end;
end;
end.
