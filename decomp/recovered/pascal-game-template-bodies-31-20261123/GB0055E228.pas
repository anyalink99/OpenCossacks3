unit GB0055E228;
interface
type
TV0055E228 = class;
TV0055E228 = class(TObject)
  Pad0: array[0..99] of Byte;
  F68: Single;
  F6C: Single;
  procedure sub_0055E228(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV0055E228.sub_0055E228(A: Integer; B: Integer; S0: Single);
begin
  F68 := S0;
  F6C := (S0 * S0);
end;
end.
