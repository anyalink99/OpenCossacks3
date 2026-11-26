unit GB0061758C;
//sym TX.sub_0061758C
//size 135
interface
type
TR = class(TObject)
  function dep_0089B208(var A, B: AnsiString): Integer;
end;
TO1 = class(TObject)
  procedure dep_00616378(const S: AnsiString);
end;
TX = class(TObject)
  procedure dep_00617404(var V: Integer);
  function dep_00617E14(V: Integer; A: Single): TO1;
  procedure sub_0061758C(R: TR; A: Single);
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TR.dep_0089B208(var A, B: AnsiString): Integer; begin Result := 0; end;
procedure TO1.dep_00616378(const S: AnsiString); begin end;
procedure TX.dep_00617404(var V: Integer); begin end;
function TX.dep_00617E14(V: Integer; A: Single): TO1; begin Result := nil; end;
procedure TX.sub_0061758C(R: TR; A: Single);
var S1, S2: AnsiString; V: Integer;
begin
  V := R.dep_0089B208(S1, S2);
  if dep_0040BE30(S1, 'ValFloat') then begin
    dep_00617404(V);
    dep_00617E14(V, A).dep_00616378(S2);
  end;
end;
end.
