unit GB00859E08;
interface
type
TI = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: AnsiString;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$14-5] of Byte;
  F14: TL;
  function sub_00859E08(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_00859E08(const S: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to F14.FC - 1 do
    if dep_0040BE30(F14.dep_0089DF30(I).FC, S) then begin
      Result := I;
      Break;
    end;
end;
end.
