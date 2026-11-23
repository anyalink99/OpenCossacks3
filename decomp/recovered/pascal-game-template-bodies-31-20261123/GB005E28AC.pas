unit GB005E28AC;
interface
type
TW005E28AC_0 = class;
TW005E28AC_1 = class;
TV005E28AC = class;
TW005E28AC_0 = class(TObject)
  function dep_00895430(const P0: AnsiString): TW005E28AC_1;
end;
TW005E28AC_1 = class(TObject)

end;
TV005E28AC = class(TObject)
  function dep_005E26E8: Integer;
  function dep_005E2750(P0: Integer): Integer;
  procedure sub_005E28AC(A: TW005E28AC_0);
end;
function dep_00895430(P0: TObject; const P1: AnsiString): Integer;
procedure dep_005E2134(P0: Integer; P1: Integer);
implementation
function TW005E28AC_0.dep_00895430(const P0: AnsiString): TW005E28AC_1;
begin Result := nil; end;
function TV005E28AC.dep_005E26E8: Integer;
begin Result := 0; end;
function TV005E28AC.dep_005E2750(P0: Integer): Integer;
begin Result := 0; end;
function dep_00895430(P0: TObject; const P1: AnsiString): Integer;
begin Result := 0; end;
procedure dep_005E2134(P0: Integer; P1: Integer);
begin end;
procedure TV005E28AC.sub_005E28AC(A: TW005E28AC_0);
var S0: TW005E28AC_1; L0: Integer; I1: Integer; L2: Integer;
begin
  if A = nil then Exit;
  S0 := A.dep_00895430('queries');
  L0 := dep_005E26E8;
  for I1 := 0 to (L0 - 1) do begin
L2 := dep_00895430(S0, '*');
dep_005E2134(dep_005E2750(I1), L2);
end;
end;
end.
