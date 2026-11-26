unit GB0055E118;
interface
type
TI = class(TObject)
  Pad0: array[0..$10-5] of Byte;
  F10: Integer;
  F14: Integer;
end;
TL = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function dep_0089DF30(I: Integer): TI;
end;
TX = class(TObject)
  Pad0: array[0..$38-5] of Byte;
  F38: TL;
  function sub_0055E118(A, B: Integer): TI;
end;
implementation
function TL.dep_0089DF30(I: Integer): TI; begin Result := nil; end;
function TX.sub_0055E118(A, B: Integer): TI;
var I: Integer;
begin
  for I := 0 to F38.FC - 1 do begin
    Result := F38.dep_0089DF30(I);
    if (Result.F10 = A) and (B = Result.F14) then Exit;
  end;
  Result := nil;
end;
end.
