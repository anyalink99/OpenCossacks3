unit GB0072D2B8;
interface
type
TS = class(TObject)
  Pad0: array[0..$18-5] of Byte;
  F18: Int64;
end;
TP = class(TObject)
  Pad0: array[0..$1A8-5] of Byte;
  F1A8: TS;
end;
TX = class(TObject)
  F4: TP;
  function sub_0072D2B8: Single;
end;
implementation
function TX.sub_0072D2B8: Single;
begin
  if F4 <> nil then
    with F4.F1A8 do begin
      F18 := ($FC0D * F18 + $3C6EF35F) mod $100000000;
      Result := F18 / 4294967296.0;
    end
  else
    Result := Random;
end;
end.
