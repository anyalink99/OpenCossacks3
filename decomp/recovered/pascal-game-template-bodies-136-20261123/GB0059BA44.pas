unit GB0059BA44;
interface
type
TR = record A, B, C, D, E, F: Integer; end;
TX = class(TObject)
  F4: Integer;
  F8: Integer;
  FC: Integer;
  F10: array of array of TR;
  F14: array of array of Single;
  procedure dep_0059CA0C;
  procedure dep_0059B96C(P: Integer);
  procedure dep_0059BA08(V: Single);
  procedure sub_0059BA44(A, B: Integer);
end;
implementation
procedure TX.dep_0059CA0C; begin end;
procedure TX.dep_0059B96C(P: Integer); begin end;
procedure TX.dep_0059BA08(V: Single); begin end;
procedure TX.sub_0059BA44(A, B: Integer);
begin
  dep_0059CA0C;
  F4 := A;
  A := B;
  F8 := A;
  SetLength(F10, F4, A);
  SetLength(F14, F4 + 1, F8 + 1);
  dep_0059B96C(0);
  dep_0059BA08(0);
end;
end.
