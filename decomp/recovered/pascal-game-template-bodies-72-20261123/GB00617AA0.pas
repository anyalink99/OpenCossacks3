unit GB00617AA0;
interface
type
TQ = class(TObject)
  function dep_006166A4(const Name: AnsiString): AnsiString;
end;
TV00617AA0 = class(TObject)
  procedure dep_00617E74;
  function dep_00617E80: Integer;
  procedure dep_00617E5C(I: Integer);
  function dep_00617E14(I: Integer): TQ;
  function sub_00617AA0(const Name: AnsiString): AnsiString;
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const Name: AnsiString; var S1, S2: AnsiString): Integer;
implementation
function TQ.dep_006166A4(const Name: AnsiString): AnsiString; begin end;
procedure TV00617AA0.dep_00617E74; begin end;
function TV00617AA0.dep_00617E80: Integer; begin Result := 0; end;
procedure TV00617AA0.dep_00617E5C(I: Integer); begin end;
function TV00617AA0.dep_00617E14(I: Integer): TQ; begin Result := nil; end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_0089B208(const Name: AnsiString; var S1, S2: AnsiString): Integer; begin Result := 0; end;
function TV00617AA0.sub_00617AA0(const Name: AnsiString): AnsiString;
var S1, S2: AnsiString; I: Integer;
begin
  if dep_0040BE30(Name, 'Clear') then
  begin
    dep_00617E74;
    Result := '';
  end
  else
  begin
    I := dep_0089B208(Name, S1, S2);
    if dep_0040BE30(S1, 'CondEval') or dep_0040BE30(S1, 'CondTyp') or dep_0040BE30(S1, 'CondComp') or
      dep_0040BE30(S1, 'CondNeg') or dep_0040BE30(S1, 'CondLogNext') or dep_0040BE30(S1, 'CondLogChildren') or
      dep_0040BE30(S1, 'StackKey') or dep_0040BE30(S1, 'ValStr') or dep_0040BE30(S1, 'Clear') or
      dep_0040BE30(S1, 'Delete') then
    begin
      if (I >= 0) and (I < dep_00617E80) then
      begin
        if dep_0040BE30(S2, 'Delete') then
        begin
          dep_00617E5C(I);
          Result := '';
        end
        else
          Result := dep_00617E14(I).dep_006166A4(S2);
      end
      else
        Result := '';
    end
    else
      Result := '';
  end;
end;
end.
