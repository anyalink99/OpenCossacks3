unit GB00545D64;
interface
type
TI = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: Single;
  F14: Integer;
  F18: Single;
end;
TIArr = array[0..0] of TI;
PIArr = ^TIArr;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TX = class(TObject)
  F4: TL;
  function sub_00545D64(A, B: Integer; X, Y: Single): TI;
end;
implementation
function TX.sub_00545D64(A, B: Integer; X, Y: Single): TI;
var I: Integer;
begin
  for I := F4.FC - 1 downto 0 do begin
    Result := F4.F8^[I];
    if (Result.F8 = A) and (Result.FC = B) and (Result.F10 = X) and (Result.F18 = Y) then
      Exit;
  end;
  Result := nil;
end;
end.
