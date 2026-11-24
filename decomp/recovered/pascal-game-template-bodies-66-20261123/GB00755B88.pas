unit GB00755B88;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type TA1 = array[0..536870911] of Byte; PA1 = ^TA1;
type
TV00755B88 = class;
TW00755B88_1 = class;
TW00755B88_2 = class;
TV00755B88 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: TW00755B88_1;
  function sub_00755B88(A: Integer; B: Integer): Byte;
end;
TW00755B88_1 = class(TObject)
  function dep_00406B7C: Integer;
end;
TW00755B88_2 = class(TObject)

end;
function dep_00406B7C(P0: TObject): Integer;
implementation
function TW00755B88_1.dep_00406B7C: Integer;
begin Result := 0; end;
function dep_00406B7C(P0: TObject): Integer;
begin Result := 0; end;
function TV00755B88.sub_00755B88(A: Integer; B: Integer): Byte;
begin
  if (A > -1) and (A <= F24.dep_00406B7C) and (B > -1) and (B <= dep_00406B7C(TW00755B88_2(PA4(F24)^[A]))) then begin
Result := PA1(TW00755B88_2(PA4(F24)^[A]))^[B];
end else begin
Result := 1;
end;
end;
end.
