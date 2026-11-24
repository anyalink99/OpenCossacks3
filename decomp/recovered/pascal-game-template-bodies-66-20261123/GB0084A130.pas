unit GB0084A130;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type TA1 = array[0..536870911] of Byte; PA1 = ^TA1;
type
TV0084A130 = class;
TV0084A130 = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  function sub_0084A130(A: Integer; B: Integer): Byte;
end;
implementation
function TV0084A130.sub_0084A130(A: Integer; B: Integer): Byte;
begin
  if (A >= 0) and (A < FC) and (B >= 0) and (B < F8) then begin
Result := PA1(PA4(F4)^[A])^[B];
Exit;
end;
  Result := 0;
end;
end.
