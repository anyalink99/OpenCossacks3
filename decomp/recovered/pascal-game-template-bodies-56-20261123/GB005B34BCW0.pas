unit GB005B34BCW0;
interface
type
TW005B34BC_0 = class;
TW005B34BC_1 = class;
TV005B34BC = class;
TW005B34BC_0 = class(TObject)
  F4: TW005B34BC_1;
end;
TW005B34BC_1 = class(TObject)
  procedure dep_005B3964(P0: TObject);
end;
TV005B34BC = class(TObject)
  procedure dep_005B3508(P0: TObject);
  procedure sub_005B34BC(A: TW005B34BC_0);
end;
function dep_005B3980(P0: TObject): TW005B34BC_0;
function dep_005B395C(P0: TObject): Integer;
implementation
procedure TW005B34BC_1.dep_005B3964(P0: TObject);
begin end;
procedure TV005B34BC.dep_005B3508(P0: TObject);
begin end;
function dep_005B3980(P0: TObject): TW005B34BC_0;
begin Result := nil; end;
function dep_005B395C(P0: TObject): Integer;
begin Result := 0; end;
procedure TV005B34BC.sub_005B34BC(A: TW005B34BC_0);
var L0: TW005B34BC_1;
begin
  if A = nil then Exit;
  if A.F4 = nil then Exit;
with TW005B34BC_0(A) do begin
  L0 := F4;
end;
  if dep_005B3980(L0) = A then begin
dep_005B3508(L0);
end else begin
A.F4.dep_005B3964(A);
if dep_005B395C(L0) <> 0 then Exit;
dep_005B3508(L0);
end;
end;
end.
