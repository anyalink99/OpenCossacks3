unit GB005E1A3C;
interface
type
TI = class(TObject)
  F4: Integer;
  F8: AnsiString;
end;
TL = class(TObject)
  function dep_0089DF30(I: Integer): TI;
end;
TLL = class(TL)
  F4: Integer;
  F8: Integer;
  FC: Integer;
end;
TX = class(TObject)
  F4: TLL;
  function sub_005E1A3C(const S: AnsiString): TI;
end;
function dep_0040BE30(const A, B: AnsiString): Boolean;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function dep_0040BE30(const A, B: AnsiString): Boolean; begin Result := False; end;
function TX.sub_005E1A3C(const S: AnsiString): TI;
var I: Integer;
begin
  Result := nil;
  for I := 0 to F4.FC - 1 do
    if dep_0040BE30(S, F4.dep_0089DF30(I).F8) then begin
      Result := F4.dep_0089DF30(I);
      Break;
    end;
end;
end.
