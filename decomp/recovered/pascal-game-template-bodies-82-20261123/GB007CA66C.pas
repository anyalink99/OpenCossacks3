unit GB007CA66C;
interface
type
TEn = (e0, e1, e2, e3, e4, e5, e6, e7);
TS = set of TEn;
TX = class(TObject)
  Pad0: array[0..$C4-5] of Byte;
  FC4: Single;
  Pad1: array[0..$190-$C8-1] of Byte;
  F190: TS;
  procedure sub_007CA66C(Value: Single);
end;
implementation
procedure TX.sub_007CA66C(Value: Single);
var L: Integer;
begin
  if FC4 <> Value then begin
    F190 := F190 + [e2, e4];
    L := PInteger(@Value)^ and Integer($FFFFFF00);
    L := L + (PInteger(@FC4)^ and $FF);
    FC4 := PSingle(@L)^;
  end;
end;
end.
