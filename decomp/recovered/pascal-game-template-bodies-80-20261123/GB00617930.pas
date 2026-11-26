unit GB00617930;
//M TX.sub_00617930
interface
type
TN = class(TObject)
  function dep_0089B208(var A, B: AnsiString): Integer;
end;
TB = class(TObject)
  function dep_006165F8(const S: AnsiString): Integer;
end;
TX = class(TObject)
  function dep_00617E80: Integer;
  function dep_00617E14(V: Integer): TB;
  function sub_00617930(N: TN): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TN.dep_0089B208(var A, B: AnsiString): Integer; begin Result := 0; end;
function TB.dep_006165F8(const S: AnsiString): Integer; begin Result := 0; end;
function TX.dep_00617E80: Integer; begin Result := 0; end;
function TX.dep_00617E14(V: Integer): TB; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_00617930(N: TN): Integer;
var S1, S2: AnsiString;
begin
  Result := N.dep_0089B208(S1, S2);
  if dep_0040BE30(S1, 'StackInd') or dep_0040BE30(S1, 'ValInt') then begin
    if (Result >= 0) and (Result < dep_00617E80) then
      Result := dep_00617E14(Result).dep_006165F8(S2)
    else
      Result := 0;
  end else
    Result := 0;
end;
end.
