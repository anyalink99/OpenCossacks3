unit GB005E1808;
interface
type
TW005E1808_0 = class;
TV005E1808 = class;
TW005E1808_0 = class(TObject)
  function dep_005E19B0: Integer;
  function dep_005E1A18(P0: Integer): Integer;
end;
TV005E1808 = class(TObject)
  procedure dep_005E19B8;
  function dep_005E184C: Integer;
  procedure sub_005E1808(A: TW005E1808_0);
end;
procedure dep_005E0BA4(P0: Integer; P1: Integer);
implementation
function TW005E1808_0.dep_005E19B0: Integer;
begin Result := 0; end;
function TW005E1808_0.dep_005E1A18(P0: Integer): Integer;
begin Result := 0; end;
procedure TV005E1808.dep_005E19B8;
begin end;
function TV005E1808.dep_005E184C: Integer;
begin Result := 0; end;
procedure dep_005E0BA4(P0: Integer; P1: Integer);
begin end;
procedure TV005E1808.sub_005E1808(A: TW005E1808_0);
var L0: Integer; I1: Integer;
begin
  if A = nil then Exit;
  dep_005E19B8;
  L0 := A.dep_005E19B0;
  for I1 := 0 to (L0 - 1) do begin
dep_005E0BA4(dep_005E184C, A.dep_005E1A18(I1));
end;
end;
end.
