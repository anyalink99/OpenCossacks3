unit GB005DEF58;
interface
type
TIt = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: AnsiString;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
end;
TX = class(TObject)
  F4: TL;
  function dep_005DEFAC(I: Integer): TIt;
  function sub_005DEF58(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TX.dep_005DEFAC(I: Integer): TIt; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005DEF58(const S: AnsiString): Integer;
var I: Integer; It: TIt;
begin
  Result := -1;
  for I := 0 to F4.FC - 1 do begin
    It := dep_005DEFAC(I);
    if dep_0040BE30(S, It.F14) then begin
      Result := I;
      Break;
    end;
  end;
end;
end.
