unit GB00617434;
interface
type
TQ = class(TObject)
  function dep_0089B208(var A, B: AnsiString): Integer;
end;
TR = class(TObject)
  procedure dep_006162C8(const S: AnsiString; Q: Integer);
end;
TX = class(TObject)
  procedure dep_00617404(var N: Integer);
  function dep_00617E14(N: Integer): TR;
  procedure sub_00617434(P: TQ; Q: Integer);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TQ.dep_0089B208(var A, B: AnsiString): Integer; begin Result := 0; end;
procedure TR.dep_006162C8(const S: AnsiString; Q: Integer); begin end;
procedure TX.dep_00617404(var N: Integer); begin end;
function TX.dep_00617E14(N: Integer): TR; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_00617434(P: TQ; Q: Integer);
var S1, S2: AnsiString; N: Integer;
begin
  Q := Q; Q := Q; Q := Q; Q := Q;
  P := P; P := P;
  N := P.dep_0089B208(S1, S2);
  if dep_0040BE30(S1, 'ValBool') then begin
    dep_00617404(N);
    dep_00617E14(N).dep_006162C8(S2, Q);
  end;
end;
end.
