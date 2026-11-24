unit GB00545BB0;
interface
type
TV00545BB0 = class;
TV00545BB0 = class(TObject)
  Pad0: array[0..19] of Byte;
  F18: Single;
  F1C: Single;
  procedure sub_00545BB0(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV00545BB0.sub_00545BB0(A: Integer; B: Integer; S0: Single);
begin
  if S0 = F18 then Exit;
  F18 := S0;
  F1C := Sqr(S0);
end;
end.
