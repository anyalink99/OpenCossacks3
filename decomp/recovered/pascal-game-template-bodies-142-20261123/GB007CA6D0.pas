unit GB007CA6D0;
interface
type
TS = set of 0..7;
TX = class(TObject)
  Pad0: array[0..$C4-5] of Byte;
  FC4: Single;
  Pad1: array[0..$190-$C8-1] of Byte;
  F190: TS;
  procedure sub_007CA6D0(B: Byte);
end;
implementation
procedure TX.sub_007CA6D0(B: Byte);
const C: TS = [2, 4];
var L: Integer;
begin
  L := (PInteger(@FC4)^ and Integer($FFFFFF00)) + B;
  if FC4 <> PSingle(@L)^ then begin
    F190 := F190 + C;
    FC4 := PSingle(@L)^;
  end;
end;
end.
