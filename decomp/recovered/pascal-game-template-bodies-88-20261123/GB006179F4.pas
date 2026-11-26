unit GB006179F4;
interface
type
TI = class(TObject)
  function dep_0061665C(const S: AnsiString): Single;
end;
TX = class(TObject)
  function dep_00617E80: Integer;
  function dep_00617E14(I: Integer): TI;
  function sub_006179F4(const P1: AnsiString): Single;
end;
function dep_0089B208(const P: AnsiString; var A, B: AnsiString): Integer;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TI.dep_0061665C(const S: AnsiString): Single; begin Result := 0; end;
function TX.dep_00617E80: Integer; begin Result := 0; end;
function TX.dep_00617E14(I: Integer): TI; begin Result := nil; end;
function dep_0089B208(const P: AnsiString; var A, B: AnsiString): Integer; begin Result := 0; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_006179F4(const P1: AnsiString): Single;
var
  I: Integer;
  S1, S2: AnsiString;
begin
  I := dep_0089B208(P1, S1, S2);
  if dep_0040BE30(S1, 'ValFloat') then begin
    if (I >= 0) and (I < dep_00617E80) then
      Result := dep_00617E14(I).dep_0061665C(S2)
    else
      Result := 0;
  end else
    Result := 0;
end;
end.
