//@TS.sub_00545D34
unit GB00545D34;
interface
type
TI = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
end;
PIArr = ^TIArr;
TIArr = array[0..$FFFFF] of TI;
TL = class(TObject)
  F4: Integer;
  F8: PIArr;
  FC: Integer;
end;
TS = class(TObject)
  F4: TL;
  function sub_00545D34(A, B: Integer): TI;
end;
implementation
function TS.sub_00545D34(A, B: Integer): TI;
var I: Integer; R: TI;
label Found;
begin
  for I := F4.FC - 1 downto 0 do begin
    R := F4.F8^[I];
    if (R.F8 = A) and (R.FC = B) then goto Found;
  end;
  R := nil;
Found:
  Result := R;
end;
end.
