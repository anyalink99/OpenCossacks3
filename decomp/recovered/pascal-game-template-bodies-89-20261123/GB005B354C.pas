//@TS.sub_005B354C
unit GB005B354C;
interface
type
TI = class(TObject)
  Pad: array[0..$10-5] of Byte;
  F10: Integer;
end;
TL = class(TObject)
  F4: Integer;
  F8: Pointer;
  FC: Integer;
end;
TS = class(TObject)
  F4: TL;
  function dep_005B35F4(I: Integer): TI;
  function sub_005B354C(X: Integer): Integer;
end;
implementation
function TS.dep_005B35F4(I: Integer): TI; begin Result := nil; end;
function TS.sub_005B354C(X: Integer): Integer;
var I: Integer;
label Found;
begin
  for I := F4.FC - 1 downto 0 do
    if dep_005B35F4(I).F10 = X then goto Found;
  I := -1;
Found:
  Result := I;
end;
end.
