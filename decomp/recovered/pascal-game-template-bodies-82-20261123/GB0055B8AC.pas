unit GB0055B8AC;
interface
type
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  F4: TL;
  function sub_0055B8AC(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0055B8AC(const S: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to F4.FC - 1 do
    if dep_0040BE30(F4.dep_0089DF30(I).FC, S) then begin
      Result := I;
      Exit;
    end;
end;
end.
