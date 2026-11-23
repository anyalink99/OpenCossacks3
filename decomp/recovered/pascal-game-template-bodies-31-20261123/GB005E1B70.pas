unit GB005E1B70;
interface
type
TW005E1B70_0 = class;
TW005E1B70_1 = class;
TV005E1B70 = class;
TW005E1B70_0 = class(TObject)
  function dep_00895430(const P0: AnsiString): TW005E1B70_1;
end;
TW005E1B70_1 = class(TObject)

end;
TV005E1B70 = class(TObject)
  function dep_005E19B0: Integer;
  function dep_005E1A18(P0: Integer): Integer;
  procedure sub_005E1B70(A: TW005E1B70_0);
end;
function dep_00895430(P0: TObject; const P1: AnsiString): Integer;
procedure dep_005E1240(P0: Integer; P1: Integer);
implementation
function TW005E1B70_0.dep_00895430(const P0: AnsiString): TW005E1B70_1;
begin Result := nil; end;
function TV005E1B70.dep_005E19B0: Integer;
begin Result := 0; end;
function TV005E1B70.dep_005E1A18(P0: Integer): Integer;
begin Result := 0; end;
function dep_00895430(P0: TObject; const P1: AnsiString): Integer;
begin Result := 0; end;
procedure dep_005E1240(P0: Integer; P1: Integer);
begin end;
procedure TV005E1B70.sub_005E1B70(A: TW005E1B70_0);
var S0: TW005E1B70_1; L0: Integer; I1: Integer; L2: Integer;
begin
  if A = nil then Exit;
  S0 := A.dep_00895430('results');
  L0 := dep_005E19B0;
  for I1 := 0 to (L0 - 1) do begin
L2 := dep_00895430(S0, '*');
dep_005E1240(dep_005E1A18(I1), L2);
end;
end;
end.
