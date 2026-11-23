unit GB00835030;
interface
type
TW00835030_0 = class;
TV00835030 = class;
TW00835030_0 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(P0: Integer): Integer;
end;
TV00835030 = class(TObject)
  procedure dep_00425D38;
  function dep_00834F70(P0: Integer): Integer;
  procedure sub_00835030(A: TW00835030_0);
end;
procedure dep_00834D30(P0: Integer; P1: Integer);
implementation
function TW00835030_0.dep_008959B0: Integer;
begin Result := 0; end;
function TW00835030_0.dep_00895D5C(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00835030.dep_00425D38;
begin end;
function TV00835030.dep_00834F70(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00834D30(P0: Integer; P1: Integer);
begin end;
procedure TV00835030.sub_00835030(A: TW00835030_0);
var L0: Integer; I1: Integer;
begin
  if A = nil then Exit;
  dep_00425D38;
  L0 := A.dep_008959B0;
  for I1 := 0 to (L0 - 1) do begin
dep_00834D30(dep_00834F70(0), A.dep_00895D5C(I1));
end;
end;
end.
