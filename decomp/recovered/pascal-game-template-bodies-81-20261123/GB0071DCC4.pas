unit GB0071DCC4;
interface
type
TIArr = array[0..0] of Integer;
PIArr = ^TIArr;
TPArr = array[0..0] of PIArr;
PPArr = ^TPArr;
TOb = class(TObject)
end;
TP = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Integer;
end;
TX = class(TObject)
  F4: TP;
  F8: TOb;
  Pad0: array[0..$8C-$C-1] of Byte;
  F8C: PPArr;
  procedure sub_0071DCC4;
end;
function dep_00425DDC(O: TOb): Integer;
function dep_0072F7F4(O: TOb; A: Integer): Integer;
implementation
function dep_00425DDC(O: TOb): Integer; begin Result := 0; end;
function dep_0072F7F4(O: TOb; A: Integer): Integer; begin Result := 0; end;
procedure TX.sub_0071DCC4;
var I, J: Integer;
begin
  if dep_00425DDC(F8) > 0 then
    for I := 0 to F4.F1C * 3 - 1 do
      for J := 0 to F4.F1C * 3 - 1 do
        F8C^[I]^[J] := dep_0072F7F4(F8, 0);
end;
end.
