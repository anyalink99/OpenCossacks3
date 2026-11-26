unit GB005E2774;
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
  function sub_005E2774(const S: AnsiString): TI;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005E2774(const S: AnsiString): TI;
var I: Integer;
begin
  Result := nil;
  for I := 0 to F4.FC - 1 do
    if dep_0040BE30(S, F4.dep_0089DF30(I).FC) then begin
      Result := F4.dep_0089DF30(I);
      Break;
    end;
end;
end.
