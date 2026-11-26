//@TS.sub_00859118
unit GB00859118;
interface
type
TI = class(TObject)
  F4: Integer;
end;
PIArr = ^TIArr;
TIArr = array[0..$FFFFF] of TI;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TS = class(TObject)
  F4: TL;
  function sub_00859118(X: Integer): Integer;
end;
implementation
function TS.sub_00859118(X: Integer): Integer;
var I: Integer;
begin
  Result := -1;
  for I := 0 to F4.FC - 1 do
    if F4.F8^[I].F4 = X then begin
      Result := I;
      Break;
    end;
end;
end.
