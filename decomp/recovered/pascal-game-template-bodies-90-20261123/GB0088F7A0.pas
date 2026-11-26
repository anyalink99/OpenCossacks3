unit GB0088F7A0;
interface
type
TR = record D: array[0..15] of Single; end;
TX = class(TObject)
  FA: array[$404..$500] of TR;
  function M(I: Integer): Single;
end;
implementation
function TX.M(I: Integer): Single;
begin
  Result := FA[I].D[11];
end;
end.
