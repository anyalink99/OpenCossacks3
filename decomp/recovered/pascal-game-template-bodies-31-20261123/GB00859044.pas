unit GB00859044;
interface
type
TV00859044 = class;
TW00859044_1 = class;
TV00859044 = class(TObject)
  procedure dep_008590D4;
  function dep_008590EC: Integer;
  procedure sub_00859044(A: TW00859044_1);
end;
TW00859044_1 = class(TObject)
  function dep_008959B0: Integer;
  function dep_00895D5C(P0: Integer): Integer;
end;
procedure dep_00858BA4(P0: Integer; P1: Integer);
implementation
procedure TV00859044.dep_008590D4;
begin end;
function TV00859044.dep_008590EC: Integer;
begin Result := 0; end;
function TW00859044_1.dep_008959B0: Integer;
begin Result := 0; end;
function TW00859044_1.dep_00895D5C(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_00858BA4(P0: Integer; P1: Integer);
begin end;
procedure TV00859044.sub_00859044(A: TW00859044_1);
var L0: Integer; I1: Integer;
begin
  dep_008590D4;
  if A = nil then Exit;
  L0 := A.dep_008959B0;
  for I1 := 0 to (L0 - 1) do begin
dep_00858BA4(dep_008590EC, A.dep_00895D5C(I1));
end;
end;
end.
