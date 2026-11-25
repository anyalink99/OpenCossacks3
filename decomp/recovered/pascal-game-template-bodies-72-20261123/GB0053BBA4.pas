unit GB0053BBA4;
interface
type
TD004AB874 = class(TObject)
  constructor dep_004AB874;
  procedure dep_004AB9EC(const S: AnsiString);
  function dep_004AEBFC(const S: AnsiString): Boolean;
  function dep_004ABAC0(I: Integer): Integer;
  function dep_004ABAF4(I: Integer): Integer;
  function dep_004ABB24(I: Integer): AnsiString;
  function dep_004AEDA0: Boolean;
end; TD004AB874C = class of TD004AB874;
var dep_004AAC98: TD004AB874C; dep_00903000, dep_00903004, dep_00903008: AnsiString;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function sub_0053BBA4(const S: AnsiString; var A, B, C: Integer; var Res: AnsiString): Integer;
implementation
constructor TD004AB874.dep_004AB874; begin end;
procedure TD004AB874.dep_004AB9EC(const S: AnsiString); begin end;
function TD004AB874.dep_004AEBFC(const S: AnsiString): Boolean; begin Result := False; end;
function TD004AB874.dep_004ABAC0(I: Integer): Integer; begin Result := 0; end;
function TD004AB874.dep_004ABAF4(I: Integer): Integer; begin Result := 0; end;
function TD004AB874.dep_004ABB24(I: Integer): AnsiString; begin end;
function TD004AB874.dep_004AEDA0: Boolean; begin Result := False; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function sub_0053BBA4(const S: AnsiString; var A, B, C: Integer; var Res: AnsiString): Integer;
var P: Integer; R: TD004AB874;
begin
  P := 1;
  Res := '';
  A := 0;
  B := 0;
  C := 0;
  Result := 0;
  R := dep_004AAC98.dep_004AB874;
  R.dep_004AB9EC('%([\w]*?)\((.*?)\)%');
  if R.dep_004AEBFC(S) then
    repeat
      Res := Res + Copy(S, P, R.dep_004ABAC0(0) - P);
      if dep_0040BE30(dep_00903004, R.dep_004ABB24(1)) then Inc(A)
      else if dep_0040BE30(dep_00903000, R.dep_004ABB24(1)) then Inc(B)
      else if dep_0040BE30(dep_00903008, R.dep_004ABB24(1)) then Inc(C);
      Inc(Result);
      P := R.dep_004ABAC0(0) + R.dep_004ABAF4(0);
    until not R.dep_004AEDA0;
  Res := Res + Copy(S, P, MaxInt);
  R.Free;
end;
end.
