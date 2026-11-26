unit GB00809634;
interface
type
{$A1}
TB = class(TObject)
  Pad0: array[0..$108-$4-1] of Byte;
  F108: Int64;
end;
TA = class(TObject)
  Pad0: array[0..$1B0-$4-1] of Byte;
  F1B0: TB;
end;
TX = class(TObject)
  F4: TA;
  Pad0: array[0..$38-$8-1] of Byte;
  F38: Int64;
  function sub_00809634: Single;
end;
{$A8}
implementation
function TX.sub_00809634: Single;
var
  A: TA;
begin Self := Self; Self := Self;
  A := F4; A := A;
  if A <> nil then
  begin
    A.F1B0.F108 := ($FC0D * A.F1B0.F108 + $3C6EF35F) mod $100000000;
    Result := F4.F1B0.F108 / 4294967296.0;
  end
  else
  begin
    F38 := ($FC0D * F38 + $3C6EF35F) mod $100000000;
    Result := F38 / 4294967296.0;
  end;
end;
end.
