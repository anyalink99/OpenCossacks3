unit GB007710C0;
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
  Pad0: array[0..$39C-5] of Byte;
  F39C: TL;
  function dep_007712F0(I: Integer): TI;
  function sub_007710C0(const S: AnsiString): Integer;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TX.dep_007712F0(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_007710C0(const S: AnsiString): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to F39C.FC - 1 do
    if dep_0040BE30(S, dep_007712F0(I).F8) then begin
      Result := I;
      Exit;
    end;
end;
end.
