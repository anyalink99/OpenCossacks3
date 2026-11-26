unit GB005DEDB4;
interface
type
T4 = class(TObject)
  function dep_005DE994: Integer;
  function dep_005DE9DC(I: Integer): WideString;
end;
TX = class(TObject)
  F4: T4;
  F8: Integer;
  FC: Integer;
  procedure sub_005DEDB4;
end;
procedure dep_0089A7EC(const S: WideString; var A, B: Integer);
implementation
function T4.dep_005DE994: Integer; begin Result := 0; end;
function T4.dep_005DE9DC(I: Integer): WideString; begin end;
procedure dep_0089A7EC(const S: WideString; var A, B: Integer); begin end;
procedure TX.sub_005DEDB4;
var A, B: Integer; I: Integer;
begin
  F8 := MaxInt;
  FC := -MaxInt;
  for I := 0 to F4.dep_005DE994 - 1 do
  begin
    dep_0089A7EC(F4.dep_005DE9DC(I), A, B);
    if A < F8 then F8 := A;
    if B > FC then FC := B;
  end;
end;
end.
