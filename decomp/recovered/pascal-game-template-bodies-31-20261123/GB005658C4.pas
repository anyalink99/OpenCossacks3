unit GB005658C4;
interface
type
TV005658C4 = class;
TV005658C4 = class(TObject)
  Pad0: array[0..415] of Byte;
  F1A4: Single;
  F1A8: Single;
  procedure sub_005658C4(A: Integer; B: Integer; S0: Single);
end;
implementation
procedure TV005658C4.sub_005658C4(A: Integer; B: Integer; S0: Single);
begin
  if F1A4 = S0 then Exit;
  F1A4 := S0;
  F1A8 := Sqr(S0);
end;
end.
