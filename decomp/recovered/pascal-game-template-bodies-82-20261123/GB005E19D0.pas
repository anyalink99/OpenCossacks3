unit GB005E19D0;
interface
type
TI = class(TObject)
  F4: Integer;
  F8: AnsiString;
end;
TL = class(TObject)
  Pad: array[0..$C-5] of Byte;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  F4: TL;
  function sub_005E19D0(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005E19D0(const S: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to F4.FC - 1 do
    if dep_0040BE30(S, F4.dep_0089DF30(I).F8) then begin
      Result := I;
      Break;
    end;
end;
end.
