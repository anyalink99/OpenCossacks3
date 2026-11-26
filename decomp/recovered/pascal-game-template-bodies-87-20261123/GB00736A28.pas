unit GB00736A28;
interface
type
TS = class(TObject)
  procedure dep_005B3E84(var Buf; Count: Integer);
end;
TX = class(TObject)
  Pad0: array[0..$1C-5] of Byte;
  F1C: Byte;
  F1D: Byte;
  procedure dep_005B4D28(P: TS);
  procedure sub_00736A28(P: TS);
end;
implementation
procedure TS.dep_005B3E84(var Buf; Count: Integer); begin end;
procedure TX.dep_005B4D28(P: TS); begin end;
procedure TX.sub_00736A28(P: TS);
begin
  dep_005B4D28(P);
  P.dep_005B3E84(F1C, 1);
  P.dep_005B3E84(F1D, 1);
end;
end.
