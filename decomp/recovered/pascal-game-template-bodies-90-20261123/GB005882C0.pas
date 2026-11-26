unit GB005882C0;
interface
type
TX = class(TObject)
  FA: array[0..11] of Integer;
  function M(I: Integer): Integer;
end;
implementation
function TX.M(I: Integer): Integer;
begin
  Result := FA[I mod 12];
end;
end.
