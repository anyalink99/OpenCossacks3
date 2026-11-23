unit GB004F0BB0;
interface
type
TV004F0BB0 = class;
TV004F0BB0 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_004F0BE4(P0: Integer): Integer;
  procedure sub_004F0BB0;
end;
procedure dep_004F074C(P0: Integer);
implementation
function TV004F0BB0.dep_00425DDC: Integer;
begin Result := 0; end;
function TV004F0BB0.dep_004F0BE4(P0: Integer): Integer;
begin Result := 0; end;
procedure dep_004F074C(P0: Integer);
begin end;
procedure TV004F0BB0.sub_004F0BB0;
var L0: Integer; I1: Integer;
begin
  L0 := dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
dep_004F074C(dep_004F0BE4(I1));
end;
end;
end.
