unit GB004CE9B4;
interface
type
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: Single;
  FA8: Single;
  function sub_004CE9B4: Double;
end;
implementation
function TX.sub_004CE9B4: Double;
begin
  Result := FA8 + FA4;
end;
end.
