//@TS.sub_0056A984
unit GB0056A984;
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
  F4: TL;
  function sub_0056A984(P: Pointer): Integer;
end;
implementation
function TS.sub_0056A984(P: Pointer): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to F4.FC - 1 do
    if F4.F8^[I] = P then begin
      Result := I;
      Break;
    end;
end;
end.
