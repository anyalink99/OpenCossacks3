unit GB00565894;
interface
type
TV00565894 = class;
TV00565894 = class(TObject)
  Pad0: array[0..399] of Byte;
  F194: Single;
  F198: Single;
  procedure sub_00565894(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV00565894.sub_00565894(A: Integer; B: Integer; S0: Single);
begin
  if F194 = S0 then Exit;
  F194 := S0;
  F198 := Sqr(S0);
end;
end.
