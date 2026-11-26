unit GB0062AB10;
interface
type
TI = class(TObject)
  F4: Integer;
  F8: Integer;
end;
TX = class(TObject)
  function dep_0062B77C: Integer;
  procedure dep_0062B6B4;
  procedure dep_0062B6C0;
  function dep_0062B754(I: Integer): TI;
  function sub_0062AB10(const Name: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer;
implementation
function TX.dep_0062B77C: Integer; begin Result := 0; end;
procedure TX.dep_0062B6B4; begin end;
procedure TX.dep_0062B6C0; begin end;
function TX.dep_0062B754(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function dep_0089B208(const S: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
function TX.sub_0062AB10(const Name: AnsiString): Integer;
var S1, S2: AnsiString; I: Integer;
begin
  Result := 0;
  if dep_0040BE30(Name, 'Count') or dep_0040BE30(Name, 'GetCount') then
    Result := dep_0062B77C
  else if dep_0040BE30(Name, 'Clear') then
    dep_0062B6B4
  else if dep_0040BE30(Name, 'Clean') then
    dep_0062B6C0
  else begin
    I := dep_0089B208(Name, S1, S2);
    if (I >= 0) and (I < dep_0062B77C) then
      if dep_0040BE30(S1, 'Get') or dep_0040BE30(S1, 'Object') then
        Result := dep_0062B754(I).F8;
  end;
end;
end.
