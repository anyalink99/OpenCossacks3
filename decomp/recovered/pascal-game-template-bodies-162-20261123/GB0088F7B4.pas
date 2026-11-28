unit GB0088F7B4;
interface
type
TP = class(TObject)
  Pad0: array[0..15] of Byte;
  FArr: array[1000..1100] of Integer;
  function M(I: Integer): Integer;
end;
implementation
function TP.M(I: Integer): Integer;
begin
  Result := FArr[I];
end;
end.
