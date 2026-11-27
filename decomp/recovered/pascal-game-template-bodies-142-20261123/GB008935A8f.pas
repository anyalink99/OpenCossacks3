unit GB008935A8f;
interface
type
TI = class(TObject)
  F4: Integer;
  F8: Int64;
end;
TIArr = array[0..0] of TI;
PIArr = ^TIArr;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TX = class(TObject)
  Pad0: array[0..$24-5] of Byte;
  F24: TL;
  function sub_008935A8(K: Int64): TI;
end;
implementation
function TX.sub_008935A8(K: Int64): TI;
var I: Integer; T: TI;
begin
  Result := nil;
  for I := 0 to F24.FC - 1 do begin
    T := F24.F8^[I];
    if K = T.F8 then begin
      Result := T;
      Break;
    end;
  end;
end;
end.
