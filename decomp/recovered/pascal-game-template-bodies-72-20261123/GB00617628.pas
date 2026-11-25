unit GB00617628;
interface
type
TItem = class(TObject)
  procedure dep_006163C0(const S, V: AnsiString);
end;
TV00617628 = class(TObject)
  procedure dep_00617E74;
  function dep_00617E80: Integer;
  function dep_00617E14(I: Integer): TItem;
  procedure dep_00617E5C(I: Integer);
  procedure dep_00617404(var I: Integer);
  procedure SetProp(const Name, Value: AnsiString);
end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean;
function dep_0089B208(const N: AnsiString; var A, B: AnsiString): Integer;
implementation
procedure TItem.dep_006163C0(const S, V: AnsiString); begin end;
procedure TV00617628.dep_00617E74; begin end;
function TV00617628.dep_00617E80: Integer; begin Result := 0; end;
function TV00617628.dep_00617E14(I: Integer): TItem; begin Result := nil; end;
procedure TV00617628.dep_00617E5C(I: Integer); begin end;
procedure TV00617628.dep_00617404(var I: Integer); begin end;
function dep_0040BE30(const S1, S2: AnsiString): Boolean; begin Result := False; end;
function dep_0089B208(const N: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
procedure TV00617628.SetProp(const Name, Value: AnsiString);
var P, S: AnsiString; I: Integer;
begin
  if dep_0040BE30(Name, 'Clear') then
    dep_00617E74
  else begin
    I := dep_0089B208(Name, P, S);
    if dep_0040BE30(P, 'CondEval') or dep_0040BE30(P, 'CondTyp') or dep_0040BE30(P, 'CondComp') or
       dep_0040BE30(P, 'CondNeg') or dep_0040BE30(P, 'CondLogNext') or dep_0040BE30(P, 'CondLogChildren') or
       dep_0040BE30(P, 'StackKey') or dep_0040BE30(P, 'ValStr') or dep_0040BE30(P, 'Clear') or
       dep_0040BE30(P, 'Delete') then begin
      if dep_0040BE30(S, 'Clear') then begin
        if (I >= 0) and (I < dep_00617E80) then dep_00617E14(I).dep_006163C0(S, Value);
      end else if dep_0040BE30(S, 'Delete') then begin
        if (I >= 0) and (I < dep_00617E80) then dep_00617E5C(I);
      end else begin
        dep_00617404(I);
        dep_00617E14(I).dep_006163C0(S, Value);
      end;
    end;
  end;
end;
end.
