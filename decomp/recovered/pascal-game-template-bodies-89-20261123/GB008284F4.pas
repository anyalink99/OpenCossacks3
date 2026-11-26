//@TS.sub_008284F4
unit GB008284F4;
interface
type
PPArr = ^TPArr;
TPArr = array[0..$FFFFF] of Pointer;
TL = class(TObject)
  F4: Integer;
  F8: PPArr;
  FC: Integer;
end;
TS = class(TObject)
  Pad: array[0..$190-5] of Byte;
  F190: TL;
  function sub_008284F4(P: Pointer): Integer;
end;
implementation
function TS.sub_008284F4(P: Pointer): Integer;
var I: Integer;
begin
  Result := -1;
  for I := F190.FC - 1 downto 0 do
    if F190.F8^[I] = P then begin
      Result := I;
      Break;
    end;
end;
end.
