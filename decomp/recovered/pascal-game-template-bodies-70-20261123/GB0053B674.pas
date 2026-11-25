unit GB0053B674;
interface
type
TD004AB874 = class(TObject)
  constructor dep_004AB874;
  procedure dep_004AB9EC(const S: AnsiString);
  function dep_004AEBFC(A: Pointer): Boolean;
  function dep_004ABAC0(I: Integer): Integer;
  function dep_004ABB24(I: Integer): AnsiString;
  function dep_004AEDA0: Boolean;
end;
TD004AB874C = class of TD004AB874;
var dep_004AAC98: TD004AB874C;
var dep_00903008, dep_0090300C: AnsiString;
function sub_0053B674(A: Pointer; Index: Integer; var Code: Integer; var S1, S2: AnsiString): Boolean;
implementation
constructor TD004AB874.dep_004AB874; begin end;
procedure TD004AB874.dep_004AB9EC(const S: AnsiString); begin end;
function TD004AB874.dep_004AEBFC(A: Pointer): Boolean; begin Result := False; end;
function TD004AB874.dep_004ABAC0(I: Integer): Integer; begin Result := 0; end;
function TD004AB874.dep_004ABB24(I: Integer): AnsiString; begin Result := ''; end;
function TD004AB874.dep_004AEDA0: Boolean; begin Result := False; end;
function sub_0053B674(A: Pointer; Index: Integer; var Code: Integer; var S1, S2: AnsiString): Boolean;
var I: Integer; Q: TD004AB874;
begin
  Result := False;
  I := 0;
  Code := 0;
  S1 := '';
  S2 := '';
  Q := dep_004AAC98.dep_004AB874;
  Q.dep_004AB9EC('%' + dep_00903008 + '\((.*?)\)%(.*?)%' + dep_0090300C + '\((.*?)\)%');
  if Q.dep_004AEBFC(A) then
    repeat
      if Index = I then begin
        Code := Q.dep_004ABAC0(2);
        S1 := Q.dep_004ABB24(1);
        S2 := Q.dep_004ABB24(2);
        Result := True;
        Break;
      end;
      Inc(I);
    until not Q.dep_004AEDA0;
  Q.Free;
end;
end.
