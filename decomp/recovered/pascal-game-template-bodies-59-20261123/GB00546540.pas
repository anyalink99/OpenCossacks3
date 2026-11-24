unit GB00546540;
interface
type
TV00546540 = class;
TV00546540 = class(TObject)
  Pad0: array[0..15] of Byte;
  F14: Single;
  F18: Single;
  procedure sub_00546540(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV00546540.sub_00546540(A: Integer; B: Integer; S0: Single);
begin
  if S0 = F14 then Exit;
  F14 := S0;
  F18 := Sqr(S0);
end;
end.
