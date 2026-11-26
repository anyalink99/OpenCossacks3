unit GB0053BAAC;
interface
type
TD004AB874 = class(TObject)
  constructor dep_004AB874;
  procedure dep_004AB9EC(const S: AnsiString);
  function dep_004AEBFC(X: TObject): Boolean;
  function dep_004AEDA0: Boolean;
end;
TD004AB874C = class of TD004AB874;
var dep_004AAC98: TD004AB874C;
function sub_0053BAAC(X: TObject; S: AnsiString): Integer;
implementation
constructor TD004AB874.dep_004AB874; begin end;
procedure TD004AB874.dep_004AB9EC(const S: AnsiString); begin end;
function TD004AB874.dep_004AEBFC(X: TObject): Boolean; begin Result := False; end;
function TD004AB874.dep_004AEDA0: Boolean; begin Result := False; end;
function sub_0053BAAC(X: TObject; S: AnsiString): Integer;
var Q: TD004AB874;
begin
  Result := 0;
  Q := dep_004AAC98.dep_004AB874;
  if S = '' then
    Q.dep_004AB9EC('%([\w]*?)\((.*?)\)%')
  else
    Q.dep_004AB9EC('%' + S + '\((.*?)\)%');
  if Q.dep_004AEBFC(X) then
    repeat
      Inc(Result);
    until not Q.dep_004AEDA0;
  Q.Free;
end;
end.
