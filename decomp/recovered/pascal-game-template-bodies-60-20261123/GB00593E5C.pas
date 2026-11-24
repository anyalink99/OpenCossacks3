unit GB00593E5C;
interface
type
TW00593E5C_0 = class;
TW00593E5C_0 = class(TObject)
  function dep_00593E4C: Integer;
end;
function dep_00593E4C(P0: Integer): Integer;
procedure sub_00593E5C(A: Integer; B: Integer; C: TW00593E5C_0);
implementation
function TW00593E5C_0.dep_00593E4C: Integer;
begin Result := 0; end;
function dep_00593E4C(P0: Integer): Integer;
begin Result := 0; end;
procedure sub_00593E5C(A: Integer; B: Integer; C: TW00593E5C_0);
begin
  dep_00593E4C((dep_00593E4C((C.dep_00593E4C + B)) + A));
end;
end.
