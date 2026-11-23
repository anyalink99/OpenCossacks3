unit GB0073EEEC;
interface
type
TV0073EEEC = class;
TV0073EEEC = class(TObject)
  Pad0: array[0..239] of Byte;
  FF4: Integer;
  FF8: Integer;
  FFC: Integer;
  F100: Integer;
  F104: Byte;
  procedure dep_0073DBDC(P0: Byte);
  procedure sub_0073EEEC(A: Integer; B: Byte; S0: Integer; S1: Integer; S2: Integer);
end;
implementation
procedure TV0073EEEC.dep_0073DBDC(P0: Byte);
begin end;
procedure TV0073EEEC.sub_0073EEEC(A: Integer; B: Byte; S0: Integer; S1: Integer; S2: Integer);
begin
  dep_0073DBDC(13);
  FF4 := S0;
  FF8 := S1;
  FFC := A;
  F100 := S2;
  F104 := B;
end;
end.
