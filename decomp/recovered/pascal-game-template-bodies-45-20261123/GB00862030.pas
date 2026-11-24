unit GB00862030;
interface
type
TW00862030_0 = class;
TW00862030_0 = class(TObject)
  function dep_00425DDC: Integer;
  function dep_00861F00(P0: Integer): Integer;
end;
function dep_00861E94(P0: Integer): AnsiString;
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
function sub_00862030(A: TW00862030_0; B: Integer): Integer;
implementation
function TW00862030_0.dep_00425DDC: Integer;
begin Result := 0; end;
function TW00862030_0.dep_00861F00(P0: Integer): Integer;
begin Result := 0; end;
function dep_00861E94(P0: Integer): AnsiString;
begin Result := ''; end;
function dep_0040BE30(const P0: AnsiString; P1: Integer): Boolean;
begin Result := False; end;
function sub_00862030(A: TW00862030_0; B: Integer): Integer;
var L0: Integer; I1: Integer;
begin
  Result := 0;
  L0 := A.dep_00425DDC;
  for I1 := 0 to (L0 - 1) do begin
if dep_0040BE30(dep_00861E94(A.dep_00861F00(I1)), B) then begin
Result := A.dep_00861F00(I1);
Break;
end;
end;
end;
end.
