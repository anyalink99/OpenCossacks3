unit GB00822140;
interface
type
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: Integer;
  Pad1: array[0..$B4-$A8-1] of Byte;
  FB4: Single;
  function sub_00822140(A: Integer): Single;
end;
implementation
function TX.sub_00822140(A: Integer): Single;
begin
  Result := (A * FB4 + FB4 * 0.5) - ((FA4 div 2) * FB4 + (FA4 mod 2) * 0.5 * FB4);
end;
end.
