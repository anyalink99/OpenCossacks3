unit GB0075D11C;
interface
type
TI = class(TObject)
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
  function dep_0075D108(I: Integer): TI;
  function sub_0075D11C(const S: AnsiString): TI;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TX.dep_0075D108(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_0075D11C(const S: AnsiString): TI;
var I: Integer;
begin
  Result := nil;
  for I := 0 to F4.FC - 1 do
    if dep_0040BE30(S, dep_0075D108(I).F14) then begin
      Result := dep_0075D108(I);
      Break;
    end;
end;
end.
