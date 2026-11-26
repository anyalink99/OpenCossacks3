unit GB0062AC64;
interface
type
TQ = class(TObject)
  F4: Single;
end;
TX = class(TObject)
  function dep_0062B77C: Integer;
  function dep_0062B754(N: Integer): TQ;
  function sub_0062AC64(const P: AnsiString): Single;
end;
function dep_0089B208(const P: AnsiString; var A, B: AnsiString): Integer;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0089B208(const P: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.dep_0062B77C: Integer; begin Result := 0; end;
function TX.dep_0062B754(N: Integer): TQ; begin Result := nil; end;
function TX.sub_0062AC64(const P: AnsiString): Single;
var A, B: AnsiString; N: Integer;
begin
  Result := 0;
  N := dep_0089B208(P, A, B);
  if (N >= 0) and (N < dep_0062B77C) and (dep_0040BE30(A, 'Get') or dep_0040BE30(A, 'Delay')) then
    Result := dep_0062B754(N).F4;
end;
end.
