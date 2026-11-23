unit GB00565864;
interface
type
TV00565864 = class;
TV00565864 = class(TObject)
  Pad0: array[0..391] of Byte;
  F18C: Single;
  F190: Single;
  procedure sub_00565864(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV00565864.sub_00565864(A: Integer; B: Integer; S0: Single);
begin
  if F18C = S0 then Exit;
  F18C := S0;
  F190 := Sqr(S0);
end;
end.
