unit GB0077120Cf;
interface
type
TI = class(TObject)
  F4: Single;
end;
TIArr = array[0..0] of TI;
PIArr = ^TIArr;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$39C-5] of Byte;
  F39C: TL;
  function sub_0077120C: TI;
end;
implementation
function TX.sub_0077120C: TI;
var I: Integer; T: TI;
begin
    if F39C.FC > 0 then begin
      Result := F39C.F8^[0];
      for I := 1 to F39C.FC - 1 do begin
        if F39C.F8^[I].F4 < Result.F4 then Result := F39C.F8^[I];
      end;
    end else
      Result := nil;
end;
end.
