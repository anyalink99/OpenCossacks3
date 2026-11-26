unit GB00546B84;
interface
type
TE = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Single;
end;
TArr = array[0..0] of TE;
PArr = ^TArr;
TL = class(TObject)
  F4: Integer;
  F8: PArr;
  FC: Integer;
end;
TX = class(TObject)
  F4: TL;
  F8: Integer;
  FC: Single;
  F10: Single;
  F14: Single;
  function sub_00546B84(A: Single): TE;
end;
implementation
function TX.sub_00546B84(A: Single): TE;
var I: Integer;
begin
  if (A >= FC) and (A < F14) then begin
    Result := nil;
    for I := F4.FC - 1 downto 0 do
      if A >= F4.F8^[I].F18 then begin
        Result := F4.F8^[I];
        Break;
      end;
  end else
    Result := nil;
end;
end.
