unit GB00551610;
interface
type
TP = class(TObject)
  function dep_0089A22C: AnsiString;
end;
TQ = class(TObject)
  procedure dep_00551358(const S: AnsiString);
end;
TX = class(TObject)
  procedure dep_00425D38;
  function dep_00551590: TQ;
  procedure sub_00551610(P: TP);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_0040C978(const S: AnsiString): Integer;
implementation
function TP.dep_0089A22C: AnsiString; begin end;
procedure TQ.dep_00551358(const S: AnsiString); begin end;
procedure TX.dep_00425D38; begin end;
function TX.dep_00551590: TQ; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_0040C978(const S: AnsiString): Integer; begin Result := 0; end;
procedure TX.sub_00551610(P: TP);
var I: Integer;
begin
  dep_00425D38;
  if dep_0040BE30(P.dep_0089A22C, 'AAF') then ;
  for I := 0 to dep_0040C978(P.dep_0089A22C) - 1 do
    dep_00551590.dep_00551358(P.dep_0089A22C);
end;
end.
