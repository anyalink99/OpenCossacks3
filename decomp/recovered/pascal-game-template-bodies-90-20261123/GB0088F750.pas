unit GB0088F750;
interface
type
TR = record D: array[0..15] of Integer; end;
TX = class(TObject)
  FA: array[$404..$500] of TR;
  procedure M(I: Integer; O: TObject);
end;
procedure dep_004A229C(O: TObject; const R: TR);
implementation
procedure dep_004A229C(O: TObject; const R: TR); begin end;
procedure TX.M(I: Integer; O: TObject);
begin
  dep_004A229C(O, FA[I]);
end;
end.
