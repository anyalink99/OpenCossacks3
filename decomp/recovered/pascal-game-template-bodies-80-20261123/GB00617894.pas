unit GB00617894;
interface
type
TN = class(TObject)
  function dep_006165BC(const S: AnsiString): TObject;
end;
TX = class(TObject)
  function dep_00617E80: Integer;
  function dep_00617E14(I: Integer): TN;
  function sub_00617894(const P: AnsiString): TObject;
end;
function dep_0089B208(const P: AnsiString; var A, B: AnsiString): Integer;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TN.dep_006165BC(const S: AnsiString): TObject; begin Result := nil; end;
function TX.dep_00617E80: Integer; begin Result := 0; end;
function TX.dep_00617E14(I: Integer): TN; begin Result := nil; end;
function dep_0089B208(const P: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_00617894(const P: AnsiString): TObject;
var N: Integer; A, B: AnsiString;
begin
  N := dep_0089B208(P, A, B);
  if dep_0040BE30(A, 'ValBool') then
  begin
    if (N >= 0) and (N < dep_00617E80) then
      Result := dep_00617E14(N).dep_006165BC(B)
    else
      Result := nil;
  end
  else
    Result := nil;
end;
end.
