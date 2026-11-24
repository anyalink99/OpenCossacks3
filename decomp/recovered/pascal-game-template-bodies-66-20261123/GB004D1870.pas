unit GB004D1870;
interface
type
TV004D1870 = class;
TV004D1870 = class(TObject)
  Pad0: array[0..315] of Byte;
  F140: Integer;
  F144: Integer;
  F148: Int64;
  procedure sub_004D1870;
end;
implementation
procedure TV004D1870.sub_004D1870;
begin
  F144 := 0;
  F140 := 0;
  F148 := 0;
end;
end.
