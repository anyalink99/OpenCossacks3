unit GB0062AA24;
interface
type
TI = class(TObject)
  F4: Integer;
end;
TX = class(TObject)
  function dep_0062B77C: Integer;
  function dep_0062B754(I: Integer): TI;
  procedure sub_0062AA24(const S: AnsiString; X: Integer; A: Integer);
end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TX.dep_0062B77C: Integer; begin Result := 0; end;
function TX.dep_0062B754(I: Integer): TI; begin Result := nil; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
procedure TX.sub_0062AA24(const S: AnsiString; X: Integer; A: Integer);
var N, V: AnsiString; I: Integer;
begin
  I := dep_0089B208(S, N, V);
  if (I >= 0) and (I < dep_0062B77C) then
    if dep_0040BE30(N, 'Set') or dep_0040BE30(N, 'Delay') then
      dep_0062B754(I).F4 := A;
end;
end.
