unit GB00629DB8;
interface
type
TI = class(TObject)
  F4: Integer;
end;
TL = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: TL;
  function dep_00629E8C(I: Integer): TI;
  function sub_00629DB8(V: Integer): Integer;
end;
implementation
function TX.dep_00629E8C(I: Integer): TI; begin Result := nil; end;
function TX.sub_00629DB8(V: Integer): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to FC.FC - 1 do
    if dep_00629E8C(I).F4 = V then begin
      Result := I;
      Break;
    end;
end;
end.
