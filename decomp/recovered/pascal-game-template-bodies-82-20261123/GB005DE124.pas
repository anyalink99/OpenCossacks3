unit GB005DE124;
interface
type
TI = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: AnsiString;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TX = class(TObject)
  F4: TL;
  function dep_005DE178(I: Integer): TI;
  function sub_005DE124(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TX.dep_005DE178(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005DE124(const S: AnsiString): Integer;
var I: Integer; O: TI;
begin
  Result := -1;
  for I := 0 to F4.FC - 1 do begin
    O := dep_005DE178(I);
    if dep_0040BE30(S, O.F8) then begin
      Result := I;
      Exit;
    end;
  end;
end;
end.
