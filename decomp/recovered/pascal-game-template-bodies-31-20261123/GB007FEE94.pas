unit GB007FEE94;
interface
type
TV007FEE94 = class;
TV007FEE94 = class(TObject)
  Pad0: array[0..179] of Byte;
  FB8: Single;
  FBC: Single;
  procedure sub_007FEE94(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV007FEE94.sub_007FEE94(A: Integer; B: Integer; S0: Single);
begin
  FBC := ((S0 / 15.0) + S0);
  FB8 := (S0 - (S0 / 50.0));
end;
end.
