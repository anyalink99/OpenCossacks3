unit GB00851FD0;
interface
type
TV00851FD0 = class;
TW00851FD0_1 = class;
TV00851FD0 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: TW00851FD0_1;
  procedure sub_00851FD0(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer);
end;
TW00851FD0_1 = class(TObject)
  Pad0: array[0..195] of Byte;
  FC8: Integer;
  FCC: Integer;
end;
implementation
procedure TV00851FD0.sub_00851FD0(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer; S3: Integer);
var T0: TW00851FD0_1;
begin
  T0 := F10;
  T0.FC8 := S3;
  T0.FCC := S2;
end;
end.
