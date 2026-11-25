unit GB0053BD6C;
interface
type
TD004AB874 = class(TObject)
  constructor dep_004AB874;
  procedure dep_004AB9EC(const S: AnsiString);
  function dep_004AEBFC(const S: AnsiString): Boolean;
  function dep_004ABAC0(I: Integer): Integer;
  function dep_004ABAF4(I: Integer): Integer;
  function dep_004AEDA0: Boolean;
end;
TD004AB874C = class of TD004AB874;
var dep_004AAC98: TD004AB874C;
function sub_0053BD6C(const A: AnsiString; B: AnsiString): AnsiString;
implementation
constructor TD004AB874.dep_004AB874; begin end;
procedure TD004AB874.dep_004AB9EC(const S: AnsiString); begin end;
function TD004AB874.dep_004AEBFC(const S: AnsiString): Boolean; begin Result := False; end;
function TD004AB874.dep_004ABAC0(I: Integer): Integer; begin Result := 0; end;
function TD004AB874.dep_004ABAF4(I: Integer): Integer; begin Result := 0; end;
function TD004AB874.dep_004AEDA0: Boolean; begin Result := False; end;
function sub_0053BD6C(const A: AnsiString; B: AnsiString): AnsiString;
var R: TD004AB874; I: Integer;
begin
  Result := '';
  R := dep_004AAC98.dep_004AB874;
  if B = '' then
    R.dep_004AB9EC('%([\w]*?)\((.*?)\)%')
  else
    R.dep_004AB9EC('%' + B + '\((.*?)\)%');
  I := 1;
  if R.dep_004AEBFC(A) then
    repeat
      Result := Result + Copy(A, I, R.dep_004ABAC0(0) - I);
      I := R.dep_004ABAC0(0) + R.dep_004ABAF4(0);
    until not R.dep_004AEDA0;
  Result := Result + Copy(A, I, MaxInt);
  R.Free;
end;
end.
