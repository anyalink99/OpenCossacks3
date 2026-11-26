unit GB006174CC;
//M TX.sub_006174CC
interface
type
TN = class(TObject)
  function dep_0089B208(var A, B: AnsiString): Integer;
end;
TB = class(TObject)
  procedure dep_00616308(const S: AnsiString; P: Integer);
end;
TX = class(TObject)
  procedure dep_00617404(var V: Integer);
  function dep_00617E14(V: Integer): TB;
  procedure sub_006174CC(N: TN; P: Integer);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TN.dep_0089B208(var A, B: AnsiString): Integer; begin Result := 0; end;
procedure TB.dep_00616308(const S: AnsiString; P: Integer); begin end;
procedure TX.dep_00617404(var V: Integer); begin end;
function TX.dep_00617E14(V: Integer): TB; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_006174CC(N: TN; P: Integer);
var S1, S2: AnsiString; V: Integer;
begin
  V := N.dep_0089B208(S1, S2);
  if dep_0040BE30(S1, 'StackInd') or dep_0040BE30(S1, 'ValInt') then begin
    dep_00617404(V);
    dep_00617E14(V).dep_00616308(S2, P);
  end;
end;
end.
