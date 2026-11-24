unit GB0072AD84;
interface
type TA4 = array[0..134217727] of Integer; PA4 = ^TA4;
type TA1 = array[0..536870911] of Byte; PA1 = ^TA1;
type
TV0072AD84 = class;
TW0072AD84_1 = class;
TW0072AD84_2 = class;
TV0072AD84 = class(TObject)
  Pad0: array[0..167] of Byte;
  FAC: TW0072AD84_1;
  function sub_0072AD84(A: Integer; B: Integer): Byte;
end;
TW0072AD84_1 = class(TObject)
  function dep_00406B7C: Integer;
end;
TW0072AD84_2 = class(TObject)

end;
function dep_00406B7C(P0: TObject): Integer;
implementation
function TW0072AD84_1.dep_00406B7C: Integer;
begin Result := 0; end;
function dep_00406B7C(P0: TObject): Integer;
begin Result := 0; end;
function TV0072AD84.sub_0072AD84(A: Integer; B: Integer): Byte;
begin
  if (A <= FAC.dep_00406B7C) and (B <= dep_00406B7C(TW0072AD84_2(PA4(FAC)^[A]))) then begin
Result := PA1(TW0072AD84_2(PA4(FAC)^[A]))^[B];
end else begin
Result := 0;
end;
end;
end.
