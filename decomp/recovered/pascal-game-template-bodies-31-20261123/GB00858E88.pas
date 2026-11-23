unit GB00858E88;
interface
type
TW00858E88_0 = class;
TV00858E88 = class;
TW00858E88_0 = class(TObject)
  function dep_00859110: Integer;
  function dep_008590E0(P0: Integer): Integer;
end;
TV00858E88 = class(TObject)
  procedure dep_008590D4;
  function dep_008590EC: Integer;
  procedure sub_00858E88(A: TW00858E88_0);
end;
procedure dep_00858B2C(P0: Integer; P1: Integer);
implementation
function TW00858E88_0.dep_00859110: Integer;
begin Result := 0; end;
function TW00858E88_0.dep_008590E0(P0: Integer): Integer;
begin Result := 0; end;
procedure TV00858E88.dep_008590D4;
begin end;
function TV00858E88.dep_008590EC: Integer;
begin Result := 0; end;
procedure dep_00858B2C(P0: Integer; P1: Integer);
begin end;
procedure TV00858E88.sub_00858E88(A: TW00858E88_0);
var L0: Integer; I1: Integer;
begin
  if A = nil then Exit;
  dep_008590D4;
  L0 := A.dep_00859110;
  for I1 := 0 to (L0 - 1) do begin
dep_00858B2C(dep_008590EC, A.dep_008590E0(I1));
end;
end;
end.
