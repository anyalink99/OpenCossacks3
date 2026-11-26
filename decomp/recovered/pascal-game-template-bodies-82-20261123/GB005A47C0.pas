unit GB005A47C0;
interface
type
TF = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TObject;
end;
TX = class(TObject)
  function dep_005A4734(const S: AnsiString): TF;
  function sub_005A47C0(S: AnsiString): TObject;
end;
implementation
function TX.dep_005A4734(const S: AnsiString): TF; begin Result := nil; end;
function TX.sub_005A47C0(S: AnsiString): TObject;
var R: TF;
begin
  R := dep_005A4734(S);
  if R <> nil then Result := R.FC else Result := nil;
end;
end.
