unit GB004EEB40;
interface
type
TV004EEB40 = class;
TV004EEB40 = class(TObject)
  function dep_004EEC64: Integer;
  function dep_004EEC34(P0: Integer): Integer;
  procedure sub_004EEB40(A: Byte);
end;
procedure dep_004EE8E4(P0: Integer; P1: Byte);
implementation
function TV004EEB40.dep_004EEC64: Integer;
begin Result := 0; end;
function TV004EEB40.dep_004EEC34(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_004EE8E4(P0: Integer; P1: Byte);
begin end;
procedure TV004EEB40.sub_004EEB40(A: Byte);
var L0: Integer; I1: Integer;
begin
  L0 := dep_004EEC64;
  for I1 := 0 to (L0 - 1) do begin
dep_004EE8E4(dep_004EEC34(I1), A);
end;
end;
end.
