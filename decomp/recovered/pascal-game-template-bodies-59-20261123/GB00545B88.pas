unit GB00545B88;
interface
type
TV00545B88 = class;
TV00545B88 = class(TObject)
  Pad0: array[0..11] of Byte;
  F10: Single;
  F14: Single;
  procedure sub_00545B88(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV00545B88.sub_00545B88(A: Integer; B: Integer; S0: Single);
begin
  if S0 = F10 then Exit;
  F10 := S0;
  F14 := Sqr(S0);
end;
end.
