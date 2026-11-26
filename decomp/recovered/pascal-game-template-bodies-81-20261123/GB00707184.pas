unit GB00707184;
interface
type
TX = class(TObject)
  function dep_00706C9C(P: Integer; var S1, S2: AnsiString; var X: Integer): Integer;
  function dep_0070715C(X, R: Integer): Integer;
  function sub_00707184(P: Integer): Boolean;
end;
implementation
function TX.dep_00706C9C(P: Integer; var S1, S2: AnsiString; var X: Integer): Integer; begin Result := 0; end;
function TX.dep_0070715C(X, R: Integer): Integer; begin Result := 0; end;
function TX.sub_00707184(P: Integer): Boolean;
var X: Integer; S1, S2: AnsiString; R: Integer;
begin
  R := dep_00706C9C(P, S1, S2, X);
  Result := dep_0070715C(X, R) > 0;
end;
end.
