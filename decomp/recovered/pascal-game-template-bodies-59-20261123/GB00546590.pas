unit GB00546590;
interface
type
TV00546590 = class;
TV00546590 = class(TObject)
  Pad0: array[0..31] of Byte;
  F24: Single;
  F28: Single;
  procedure sub_00546590(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV00546590.sub_00546590(A: Integer; B: Integer; S0: Single);
begin
  if S0 = F24 then Exit;
  F24 := S0;
  F28 := Sqr(S0);
end;
end.
