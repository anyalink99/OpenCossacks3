unit GB00546BDC;
interface
type
TOb = class(TObject)
  Pad0: array[0..$28-5] of Byte;
  F28: Single;
end;
TOArr = array[0..0] of TOb;
POArr = ^TOArr;
TL = class(TObject)
  F4: Integer;
  F8: POArr;
  FC: Integer;
end;
TX = class(TObject)
  F4: TL;
  Pad0: array[0..$1C-9] of Byte;
  F1C: Single;
  F20: Single;
  F24: Single;
  function sub_00546BDC(V: Single): TOb;
end;
implementation
function TX.sub_00546BDC(V: Single): TOb;
var I: Integer;
begin
  if (V >= F1C) and (V < F24) then begin
    Result := nil;
    for I := F4.FC - 1 downto 0 do
      if V >= F4.F8^[I].F28 then begin
        Result := F4.F8^[I];
        Break;
      end;
  end else
    Result := nil;
end;
end.
