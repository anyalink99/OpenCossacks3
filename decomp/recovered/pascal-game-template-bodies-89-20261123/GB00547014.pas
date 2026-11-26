unit GB00547014;
interface
type
TI = class(TObject)
  Pad0: array[0..$11-5] of Byte;
  F11: Boolean;
end;
TIA = array[0..1000] of TI;
PIA = ^TIA;
TL = class(TObject)
  F4: Integer;
  F8: PIA;
  FC: Integer;
end;
TA = class(TObject)
  F4: TL;
end;
TX = class(TObject)
  F4: TA;
  function sub_00547014: Boolean;
end;
implementation
function TX.sub_00547014: Boolean;
var I: Integer;
begin
  Result := False;
  for I := 0 to F4.F4.FC - 1 do
    if F4.F4.F8^[I].F11 then begin
      Result := True;
      Break;
    end;
end;
end.
