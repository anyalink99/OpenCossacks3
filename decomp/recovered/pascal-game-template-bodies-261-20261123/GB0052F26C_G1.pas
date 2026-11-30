unit GB0052F26C_G1;
{ _Unit376 level stack (TX of round 136's GB0052F200): drop the entries of the current level, then leave it }
interface
type
TR = record A, B, C: Integer; end;
TX = class(TObject)
  F4: array of TR;
  F8: Integer;
  FC: Integer;
  procedure sub_0052F26C;
end;
implementation
procedure TX.sub_0052F26C;
begin
  while F8 > 0 do
  begin
    if F4[F8 - 1].C < FC then Break;
    Dec(F8);
  end;
  Dec(FC);
end;
end.
