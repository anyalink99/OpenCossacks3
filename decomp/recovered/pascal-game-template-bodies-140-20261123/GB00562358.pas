unit GB00562358;
// sym: TX.sub_00562358
interface
type
TItem = class(TObject) Pad: array[4..$53] of Byte; F54: Single; end;
TItems = array[0..1000] of TItem;
TL = class(TObject) F4: Integer; F8: ^TItems; FC: Integer; end;
TX = class(TObject)
  F4, F8: Integer;
  FC: TL;
  function sub_00562358(V: Single): Integer;
end;
implementation
function TX.sub_00562358(V: Single): Integer;
var I: Integer;
begin
  Result := FC.FC - 1;
  for I := FC.FC - 1 downto 0 do
    if V >= FC.F8[I].F54 then begin Result := I; Break; end;
end;
end.
