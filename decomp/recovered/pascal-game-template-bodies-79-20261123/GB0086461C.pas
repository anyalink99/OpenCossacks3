unit GB0086461C;
interface
type
TIt = class(TObject)
  procedure v0; virtual; abstract;
  procedure v1; virtual; abstract;
  procedure v2; virtual; abstract;
  procedure v3; virtual; abstract;
  procedure v4; virtual; abstract;
  procedure v5; virtual; abstract;
  procedure v6; virtual; abstract;
  procedure v7; virtual; abstract;
  procedure v8; virtual; abstract;
  procedure v9; virtual; abstract;
  procedure v10; virtual; abstract;
  function V2C: Integer; virtual; abstract;
  function V30: Integer; virtual; abstract;
end;
TV0086461C = class(TObject)
  function dep_00863B54: Integer;
  function dep_00863AA0(I: Integer): TIt;
  procedure M(var S: AnsiString);
end;
function dep_006BE410(A, B: Integer): AnsiString;
function dep_006BE484(const S: AnsiString): AnsiString;
implementation
function TV0086461C.dep_00863B54: Integer; begin Result := 0; end;
function TV0086461C.dep_00863AA0(I: Integer): TIt; begin Result := nil; end;
function dep_006BE410(A, B: Integer): AnsiString; begin end;
function dep_006BE484(const S: AnsiString): AnsiString; begin end;
procedure TV0086461C.M(var S: AnsiString);
var I, A, B: Integer;
begin
  S := '';
  for I := 0 to dep_00863B54 - 1 do
  begin
    A := dep_00863AA0(I).V2C;
    B := dep_00863AA0(I).V30;
    S := S + dep_006BE410(A, B);
  end;
  S := dep_006BE484(S);
end;
end.
