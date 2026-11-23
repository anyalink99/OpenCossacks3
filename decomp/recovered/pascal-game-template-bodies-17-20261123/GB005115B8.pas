unit GB005115B8;
interface
type
TV005115B8 = class;
TV005115B8 = class(TObject)
  Pad0: array[0..171] of Byte;
  FB0: Integer;
  FB4: Integer;
  FB8: Integer;
  FBC: Integer;
  FC0: Integer;
  FC4: Integer;
  FC8: Integer;
  FCC: Integer;
  Pad1: array[0..7] of Byte;
  FD8: Byte;
  procedure sub_005115B8(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer; S4: Integer; S5: Integer; S6: Integer; S7: Integer);
end;
implementation
procedure TV005115B8.sub_005115B8(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer; S4: Integer; S5: Integer; S6: Integer; S7: Integer);
begin
  FB0 := S0;
  FB4 := S1;
  FB8 := S2;
  FBC := S3;
  FC8 := S4;
  FCC := S5;
  FC0 := S6;
  FC4 := S7;
  FD8 := 0;
end;
end.
