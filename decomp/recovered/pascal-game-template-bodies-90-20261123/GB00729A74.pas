unit GB00729A74;
interface
type
TK = class(TObject)
  Pad: array[0..$B-4] of Byte;
  FC: AnsiString;
end;
TI = class(TObject)
  Pad: array[0..$B-4] of Byte;
  FC: TK;
end;
TG = class(TObject)
  Pad: array[0..$B-4] of Byte;
  FC: Integer;
  function dep_007298E0(J: Integer): TI;
end;
TX = class(TObject)
  Pad: array[0..$B-4] of Byte;
  FC: Integer;
  function dep_00729A30(I: Integer): TG;
  function sub_00729A74(S: AnsiString): TI;
end;
implementation
function TG.dep_007298E0(J: Integer): TI; begin Result := nil; end;
function TX.dep_00729A30(I: Integer): TG; begin Result := nil; end;
function TX.sub_00729A74(S: AnsiString): TI;
var I, J: Integer;
begin
  Result := nil;
  for I := 0 to FC - 1 do
    for J := 0 to dep_00729A30(I).FC - 1 do
      if dep_00729A30(I).dep_007298E0(J).FC.FC = S then
      begin
        Result := dep_00729A30(I).dep_007298E0(J);
        Exit;
      end;
end;
end.
