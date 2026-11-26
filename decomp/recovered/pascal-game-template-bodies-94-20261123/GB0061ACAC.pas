unit GB0061ACAC;
interface
type
TN = class(TObject)
  procedure dep_0060500C(X: Integer);
end;
TL = class(TObject)
  function dep_0060590C(N: Integer): TN;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  procedure dep_00605C44(X: Integer);
  function dep_00605D68: Integer;
  procedure sub_0061ACAC(const S: AnsiString; X: Integer);
end;
function dep_0089B208(const P: AnsiString; var A, B: AnsiString): Integer;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0089B208(const P: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TN.dep_0060500C(X: Integer); begin end;
function TL.dep_0060590C(N: Integer): TN; begin Result := nil; end;
procedure TX.dep_00605C44(X: Integer); begin end;
function TX.dep_00605D68: Integer; begin Result := 0; end;
procedure TX.sub_0061ACAC(const S: AnsiString; X: Integer);
var A, B: AnsiString; N: Integer;
begin
  if dep_0040BE30(S, 'ActivePathIndex') then
    dep_00605C44(X)
  else begin
    N := dep_0089B208(S, A, B);
    if dep_0040BE30(A, 'PathsCurrentNodeIndex') and (N >= 0) and (N < dep_00605D68) then
      FC.dep_0060590C(N).dep_0060500C(X);
  end;
end;
end.
