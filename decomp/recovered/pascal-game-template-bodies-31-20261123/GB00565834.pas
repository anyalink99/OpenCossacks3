unit GB00565834;
interface
type
TV00565834 = class;
TV00565834 = class(TObject)
  Pad0: array[0..355] of Byte;
  F168: Single;
  F16C: Single;
  procedure sub_00565834(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV00565834.sub_00565834(A: Integer; B: Integer; S0: Single);
begin
  if F168 = S0 then Exit;
  F168 := S0;
  F16C := Sqr(S0);
end;
end.
