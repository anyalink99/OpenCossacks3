unit GB0053B874;
interface
type
TD004AB874 = class(TObject)
  constructor dep_004AB874;
  procedure dep_004AB9EC(const S: AnsiString);
  function dep_004AEBFC(const S: AnsiString): Boolean;
  function dep_004AEDA0: Boolean;
  function dep_004ABAC0(I: Integer): Integer;
  function dep_004ABAF4(I: Integer): Integer;
  function dep_004ABB24(I: Integer): AnsiString;
end;
TD004AB874C = class of TD004AB874;
var dep_004AAC98: TD004AB874C;
function sub_0053B874(const Text: AnsiString; Index: Integer; var Name: AnsiString; var P1, P2: Integer; var Value: AnsiString): Boolean;
implementation
constructor TD004AB874.dep_004AB874; begin end;
procedure TD004AB874.dep_004AB9EC(const S: AnsiString); begin end;
function TD004AB874.dep_004AEBFC(const S: AnsiString): Boolean; begin Result := False; end;
function TD004AB874.dep_004AEDA0: Boolean; begin Result := False; end;
function TD004AB874.dep_004ABAC0(I: Integer): Integer; begin Result := 0; end;
function TD004AB874.dep_004ABAF4(I: Integer): Integer; begin Result := 0; end;
function TD004AB874.dep_004ABB24(I: Integer): AnsiString; begin Result := ''; end;
function sub_0053B874(const Text: AnsiString; Index: Integer; var Name: AnsiString; var P1, P2: Integer; var Value: AnsiString): Boolean;
var I: Integer; R: TD004AB874;
begin
  Result := False;
  I := 0;
  P1 := 0;
  P2 := 0;
  Value := '';
  R := dep_004AAC98.dep_004AB874;
  if Name = '' then R.dep_004AB9EC('%([\w]*?)\((.*?)\)%')
  else R.dep_004AB9EC('%' + Name + '\((.*?)\)%');
  if R.dep_004AEBFC(Text) then
    repeat
      if I = Index then begin
        P1 := R.dep_004ABAC0(0);
        P2 := R.dep_004ABAF4(0);
        if Name = '' then begin
          Name := R.dep_004ABB24(1);
          Value := R.dep_004ABB24(2);
        end else
          Value := R.dep_004ABB24(1);
        Result := True;
        Break;
      end;
      Inc(I);
    until not R.dep_004AEDA0;
  R.Free;
end;
end.
