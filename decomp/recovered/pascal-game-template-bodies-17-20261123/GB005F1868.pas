unit GB005F1868;
interface
type
TV005F1868 = class;
TV005F1868 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Integer;
  F1C: Integer;
  F20: Integer;
  procedure sub_005F1868(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer);
end;
implementation
procedure TV005F1868.sub_005F1868(A: Integer; B: Integer; S0: Integer; S1: Integer; S2: Integer);
begin
  F18 := S0;
  F1C := S1;
  F20 := S2;
end;
end.
