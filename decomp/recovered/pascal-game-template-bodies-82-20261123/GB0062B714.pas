unit GB0062B714;
interface
type
TI = class(TObject)
  Pad0: array[0..8-5] of Byte;
  F8: Pointer;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  function dep_0062B754(I: Integer): TI;
  function sub_0062B714(P: Pointer): Integer;
end;
implementation
function TX.dep_0062B754(I: Integer): TI; begin Result := nil; end;
function TX.sub_0062B714(P: Pointer): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to FC.FC - 1 do
    if dep_0062B754(I).F8 = P then begin
      Result := I;
      Exit;
    end;
end;
end.
