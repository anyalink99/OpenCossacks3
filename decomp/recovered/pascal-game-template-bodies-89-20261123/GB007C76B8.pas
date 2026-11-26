unit GB007C76B8;
//SYM TX.sub_007C76B8
interface
type
TS8 = set of 0..7;
TP = class(TObject)
  Pad0: array[0..$3C-5] of Byte;
  F3C: TS8;
end;
TA = class(TObject)
  Pad0: array[0..$A0-5] of Byte;
  FA0: TP;
end;
TX = class(TObject)
  Pad0: array[0..$A4-5] of Byte;
  FA4: TA;
  procedure dep_004CC4E4(B: Byte);
  procedure dep_004CC4FC(B: Byte);
  procedure sub_007C76B8(P: TP);
end;
implementation
procedure TX.dep_004CC4E4(B: Byte); begin end;
procedure TX.dep_004CC4FC(B: Byte); begin end;
procedure TX.sub_007C76B8(P: TP);
begin
  FA4.FA0 := P;
  if 2 in P.F3C then dep_004CC4E4(2) else dep_004CC4FC(2);
end;
end.
