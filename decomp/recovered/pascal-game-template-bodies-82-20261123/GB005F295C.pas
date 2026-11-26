unit GB005F295C;
interface
type
TX = class(TObject)
  Pad0: array[0..$C-5] of Byte;
  FC: Single;
  Pad1: Integer;
  F14: Single;
  F18: Single;
  F1C: Single;
  procedure sub_005F295C(W: Double; X, Y, Z: Single);
end;
implementation
procedure TX.sub_005F295C(W: Double; X, Y, Z: Single);
var L: Double;
begin
  if FC <> 0 then begin
    L := W / FC;
    F14 := X * L + F14;
    F18 := Y * L + F18;
    F1C := Z * L + F1C;
  end;
end;
end.
