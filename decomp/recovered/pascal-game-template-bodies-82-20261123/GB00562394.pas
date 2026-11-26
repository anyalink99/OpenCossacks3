unit GB00562394;
interface
type
TI = class(TObject)
  Pad0: array[0..$54-5] of Byte;
  F54: Single;
end;
TIArr = array[0..0] of Pointer;
PIArr = ^TIArr;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TA = class(TObject)
  Pad0: array[0..$190-5] of Byte;
  F190: Single;
end;
TX = class(TObject)
  F4: TA;
  F8: Integer;
  FC: TL;
  function sub_00562394(V: Single): Integer;
end;
implementation
function TX.sub_00562394(V: Single): Integer;
var I, N: Integer;
begin
  N := FC.FC - 1;
  Result := N;
  for I := N downto 0 do
    if (V >= F4.F190) and (V >= TI(FC.F8^[I]).F54) then begin
      Result := I;
      Break;
    end;
end;
end.
