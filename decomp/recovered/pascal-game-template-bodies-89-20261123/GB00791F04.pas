unit GB00791F04;
//SYM TX.sub_00791F04
interface
type
TX = class(TObject)
  Pad0: array[0..$88-5] of Byte;
  F88: Single;
  Pad1: array[0..$E4-$8C-1] of Byte;
  FE4: Integer;
  function sub_00791F04(A: Integer): Single;
end;
implementation
function TX.sub_00791F04(A: Integer): Single;
begin
  Result := (A + FE4) * F88;
end;
end.
