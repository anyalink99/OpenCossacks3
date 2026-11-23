unit GB0075D1A0;
interface
type
TV0075D1A0 = class;
TV0075D1A0 = class(TObject)
  function dep_0075D1C8: Integer;
  procedure dep_0075D16C(P0: Integer);
  procedure sub_0075D1A0;
end;
implementation
function TV0075D1A0.dep_0075D1C8: Integer;
begin Result := 0; end;
procedure TV0075D1A0.dep_0075D16C(P0: Integer);
begin end;
procedure TV0075D1A0.sub_0075D1A0;
var L0: Integer; I1: Integer;
begin
  L0 := dep_0075D1C8;
  for I1 := (L0 - 1) downto 0 do begin
dep_0075D16C(I1);
end;
end;
end.
