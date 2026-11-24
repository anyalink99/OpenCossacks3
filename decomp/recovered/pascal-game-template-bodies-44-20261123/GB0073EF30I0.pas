unit GB0073EF30I0;
interface
type
TV0073EF30 = class;
TV0073EF30 = class(TObject)
  Pad0: array[0..259] of Byte;
  F108: Integer;
  F10C: Integer;
  F110: Integer;
  F114: Byte;
  F115: Byte;
  procedure dep_0073DBDC(P0: Byte);
  procedure sub_0073EF30(A: Byte; B: Byte; S0: Integer; S1: Integer; S2: Integer);
end;
implementation
procedure TV0073EF30.dep_0073DBDC(P0: Byte);
begin end;
procedure TV0073EF30.sub_0073EF30(A: Byte; B: Byte; S0: Integer; S1: Integer; S2: Integer);
begin
  dep_0073DBDC(15);
  F108 := S0;
  F10C := S1;
  F110 := S2;
  F114 := A;
  F115 := (B);
end;
end.
