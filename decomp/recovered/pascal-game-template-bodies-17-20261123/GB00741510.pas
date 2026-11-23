unit GB00741510;
interface
type
TV00741510 = class;
TV00741510 = class(TObject)
  Pad0: array[0..227] of Byte;
  FE8: Integer;
  FEC: Integer;
  procedure dep_00741538(P0: Byte);
  procedure sub_00741510(A: Integer; B: Integer; S0: Integer; S1: Integer);
end;
implementation
procedure TV00741510.dep_00741538(P0: Byte);
begin end;
procedure TV00741510.sub_00741510(A: Integer; B: Integer; S0: Integer; S1: Integer);
begin
  dep_00741538(6);
  FE8 := S0;
  FEC := S1;
end;
end.
