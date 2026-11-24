unit GB0078AC04;
interface
type
TV0078AC04 = class;
TV0078AC04 = class(TObject)
  function dep_0078A374: Integer;
  procedure dep_0078B8A8(P0: Integer; P1: Byte);
  procedure sub_0078AC04(A: Byte);
end;
implementation
function TV0078AC04.dep_0078A374: Integer;
begin Result := 0; end;
procedure TV0078AC04.dep_0078B8A8(P0: Integer; P1: Byte);
begin end;
procedure TV0078AC04.sub_0078AC04(A: Byte);
var L0: Integer; I1: Integer;
begin
  L0 := dep_0078A374;
  for I1 := 0 to (L0 - 1) do begin
dep_0078B8A8(I1, A);
end;
end;
end.
