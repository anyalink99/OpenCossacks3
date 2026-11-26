unit GB00704638;
//SYM TX.sub_00704638
interface
type
TL = class(TObject) F4: Integer; F8: Integer; end;
TX = class(TObject)
  Pad0: array[0..$30-5] of Byte;
  F30: Boolean;
  Pad1: array[0..$38-$31-1] of Byte;
  F38: array[0..100] of Integer;
  Pad2: array[0..$27C-$38-404-1] of Byte;
  F27C: TL;
  procedure sub_00704638(I, V: Integer);
end;
implementation
procedure TX.sub_00704638(I, V: Integer);
var P: PInteger;
begin
  if (I >= 0) and (I < F27C.F8) then begin
    P := @F38;
    Inc(P, I);
    P^ := V;
    F30 := True;
  end;
end;
end.
