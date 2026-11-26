unit GB005FA828;
interface
type
TI = class(TObject)
  F4: Integer;
  F8: AnsiString;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$304-5] of Byte;
  F304: TL;
  function sub_005FA828(const S: AnsiString): TI;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005FA828(const S: AnsiString): TI;
var I: Integer;
begin
  for I := F304.FC - 1 downto 0 do begin
    Result := F304.dep_0089DF30(I);
    if dep_0040BE30(Result.F8, S) then Exit;
  end;
  Result := nil;
end;
end.
