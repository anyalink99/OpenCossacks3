unit GB0073EE94;
interface
type
TV0073EE94 = class;
TV0073EE94 = class(TObject)
  Pad0: array[0..211] of Byte;
  FD8: Byte;
  Pad1: array[0..2] of Byte;
  FDC: Integer;
  FE0: Integer;
  FE4: Byte;
  Pad2: array[0..2] of Byte;
  FE8: Integer;
  FEC: Integer;
  FF0: Byte;
  procedure dep_0073DBDC(P0: Byte);
  procedure sub_0073EE94(A: Byte; B: Integer; S0: Integer; S1: Byte; S2: Integer; S3: Integer; S4: Byte);
end;
implementation
procedure TV0073EE94.dep_0073DBDC(P0: Byte);
begin end;
procedure TV0073EE94.sub_0073EE94(A: Byte; B: Integer; S0: Integer; S1: Byte; S2: Integer; S3: Integer; S4: Byte);
begin
  dep_0073DBDC(11);
  FD8 := A;
  FDC := B;
  FE0 := S0;
  FE4 := S1;
  FE8 := S2;
  FEC := S3;
  FF0 := S4;
end;
end.
