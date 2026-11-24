unit GB00729484P1;
interface
type
TW00729484_0 = class;
TV00729484 = class;
TW00729484_0 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(P0: Integer): Integer;
end;
TV00729484 = class(TObject)
  procedure dep_00425D38;
  function dep_00729450: Integer;
  procedure sub_00729484(A: TW00729484_0);
end;
procedure dep_00729328(P0: Integer; P1: Integer);
implementation
function TW00729484_0.dep_008959B0: Integer;
begin Result := 0; end;
function TW00729484_0.dep_00895D5C(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00729484.dep_00425D38;
begin end;
function TV00729484.dep_00729450: Integer;
begin Result := 0; end;
procedure dep_00729328(P0: Integer; P1: Integer);
begin end;
procedure TV00729484.sub_00729484(A: TW00729484_0);
var L0: Integer; L2: Integer; I1: Integer;
begin
  if A = nil then Exit;
  dep_00425D38;
  L0 := A.dep_008959B0;
  for I1 := 0 to (L0 - 1) do begin
L2 := A.dep_00895D5C(I1);
dep_00729328(dep_00729450, L2);
end;
end;
end.
