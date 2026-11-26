unit GB0053B598;
//M TX.sub_0053B598
interface
type
TX = class;
TR = class(TObject)
  constructor dep_004AB874;
  procedure dep_004AB9EC(const S: AnsiString);
  function dep_004AEBFC(X: TX): Boolean;
  function dep_004AEDA0: Boolean;
end;
TRC = class of TR;
TX = class(TObject)
  function sub_0053B598: Integer;
end;
var dep_004AAC98: TRC;
dep_00903008, dep_0090300C: AnsiString;
implementation
constructor TR.dep_004AB874; begin end;
procedure TR.dep_004AB9EC(const S: AnsiString); begin end;
function TR.dep_004AEBFC(X: TX): Boolean; begin Result := False; end;
function TR.dep_004AEDA0: Boolean; begin Result := False; end;
function TX.sub_0053B598: Integer;
var R: TR;
begin
  Result := 0;
  R := dep_004AAC98.dep_004AB874;
  R.dep_004AB9EC('%' + dep_00903008 + '\((.*?)\)%(.*?)%' + dep_0090300C + '\((.*?)\)%');
  if R.dep_004AEBFC(Self) then
    repeat
      Inc(Result);
    until not R.dep_004AEDA0;
  R.Free;
end;
end.
