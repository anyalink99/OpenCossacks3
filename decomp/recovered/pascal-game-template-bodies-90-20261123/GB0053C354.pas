unit GB0053C354;
interface
type
TR = record D: array[0..8] of Integer; end;
TA = array[0..1000] of TR;
PA = ^TA;
TX = class(TObject)
  Pad0: array[0..$40-5] of Byte;
  F40: PA;
  F44: Integer;
  procedure M(I: Integer; V: Integer);
end;
implementation
procedure TX.M(I: Integer; V: Integer);
begin
  if (I >= 0) and (I < F44) then F40[I].D[0] := V;
end;
end.
